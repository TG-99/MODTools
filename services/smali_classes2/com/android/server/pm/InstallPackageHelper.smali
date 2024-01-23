.class final Lcom/android/server/pm/InstallPackageHelper;
.super Ljava/lang/Object;
.source "InstallPackageHelper.java"


# instance fields
.field private final mApexManager:Lcom/android/server/pm/ApexManager;

.field private final mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

.field private final mArtManagerService:Lcom/android/server/pm/dex/ArtManagerService;

.field private final mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

.field private final mContext:Landroid/content/Context;

.field private final mDexManager:Lcom/android/server/pm/dex/DexManager;

.field private final mIncrementalManager:Landroid/os/incremental/IncrementalManager;

.field private final mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

.field private mIsPerfLockAcquired:Z

.field private final mPackageAbiHelper:Lcom/android/server/pm/PackageAbiHelper;

.field private final mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

.field private final mPm:Lcom/android/server/pm/PackageManagerService;

.field private final mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

.field private final mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

.field private final mViewCompiler:Lcom/android/server/pm/dex/ViewCompiler;


# direct methods
.method constructor <init>(Lcom/android/server/pm/PackageManagerService;)V
    .registers 3

    new-instance v0, Lcom/android/server/pm/AppDataHelper;

    invoke-direct {v0, p1}, Lcom/android/server/pm/AppDataHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-direct {p0, p1, v0}, Lcom/android/server/pm/InstallPackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/AppDataHelper;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/pm/PackageManagerService;Lcom/android/server/pm/AppDataHelper;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    iput-object p1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    iput-object p2, p0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    new-instance v0, Lcom/android/server/pm/BroadcastHelper;

    iget-object v1, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-direct {v0, v1}, Lcom/android/server/pm/BroadcastHelper;-><init>(Lcom/android/server/pm/PackageManagerServiceInjector;)V

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    new-instance v0, Lcom/android/server/pm/RemovePackageHelper;

    invoke-direct {v0, p1}, Lcom/android/server/pm/RemovePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getIncrementalManager()Landroid/os/incremental/IncrementalManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getApexManager()Lcom/android/server/pm/ApexManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mApexManager:Lcom/android/server/pm/ApexManager;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getDexManager()Lcom/android/server/pm/dex/DexManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getArtManagerService()Lcom/android/server/pm/dex/ArtManagerService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mArtManagerService:Lcom/android/server/pm/dex/ArtManagerService;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPackageDexOptimizer()Lcom/android/server/pm/PackageDexOptimizer;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getAbiHelper()Lcom/android/server/pm/PackageAbiHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPackageAbiHelper:Lcom/android/server/pm/PackageAbiHelper;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getViewCompiler()Lcom/android/server/pm/dex/ViewCompiler;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mViewCompiler:Lcom/android/server/pm/dex/ViewCompiler;

    iget-object v0, p1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSharedLibrariesImpl()Lcom/android/server/pm/SharedLibrariesImpl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    return-void
.end method

.method private addForInitLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->scanSystemPackageLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;)Landroid/util/Pair;

    move-result-object v0

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/pm/ScanResult;

    iget-object v2, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget-boolean v3, v1, Lcom/android/server/pm/ScanResult;->mSuccess:Z

    if-eqz v3, :cond_6e

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v3

    const/4 v4, 0x0

    :try_start_1a
    iget-object v5, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/android/server/pm/ReconcileRequest;

    invoke-static {v5, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    iget-object v8, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v9, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v9, p1}, Lcom/android/server/pm/PackageManagerService;->getSettingsVersionForPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v9

    invoke-static {v5, v9}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v9

    invoke-direct {v6, v7, v8, v9}, Lcom/android/server/pm/ReconcileRequest;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    iget-object v8, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v8}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v8

    iget-object v9, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v9, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-static {v6, v7, v8, v9}, Lcom/android/server/pm/ReconcilePackageUtils;->reconcilePackages(Lcom/android/server/pm/ReconcileRequest;Lcom/android/server/pm/SharedLibrariesImpl;Lcom/android/server/pm/KeySetManagerService;Lcom/android/server/pm/Settings;)Ljava/util/Map;

    move-result-object v7

    invoke-direct {p0, v1}, Lcom/android/server/pm/InstallPackageHelper;->optimisticallyRegisterAppId(Lcom/android/server/pm/ScanResult;)Z

    move-result v8

    move v4, v8

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/ReconciledPackage;

    iget-object v9, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v9, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v9}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v9

    invoke-virtual {p0, v8, v9}, Lcom/android/server/pm/InstallPackageHelper;->commitReconciledScanResultLocked(Lcom/android/server/pm/ReconciledPackage;[I)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    :try_end_5f
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_1a .. :try_end_5f} :catch_64
    .catchall {:try_start_1a .. :try_end_5f} :catchall_62

    nop

    :try_start_60
    monitor-exit v3

    goto :goto_6e

    :catchall_62
    move-exception v4

    goto :goto_6c

    :catch_64
    move-exception v5

    if-eqz v4, :cond_6a

    invoke-direct {p0, v1}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_6a
    nop

    throw v5

    :goto_6c
    monitor-exit v3
    :try_end_6d
    .catchall {:try_start_60 .. :try_end_6d} :catchall_62

    throw v4

    :cond_6e
    :goto_6e
    if-eqz v2, :cond_86

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v3

    :try_start_75
    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5, v6}, Lcom/android/server/pm/Settings;->disableSystemPackageLPw(Ljava/lang/String;Z)Z

    monitor-exit v3

    goto :goto_86

    :catchall_83
    move-exception v4

    monitor-exit v3
    :try_end_85
    .catchall {:try_start_75 .. :try_end_85} :catchall_83

    throw v4

    :cond_86
    :goto_86
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    if-eqz v3, :cond_b4

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b4

    iget-object v3, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    if-eqz v3, :cond_b4

    iget-object v3, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->isLoading()Z

    move-result v3

    if-eqz v3, :cond_b4

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/android/server/pm/IncrementalProgressListener;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v5, v6, v7}, Lcom/android/server/pm/IncrementalProgressListener;-><init>(Ljava/lang/String;Lcom/android/server/pm/PackageManagerService;)V

    invoke-virtual {v3, v4, v5}, Landroid/os/incremental/IncrementalManager;->registerLoadingProgressCallback(Ljava/lang/String;Landroid/content/pm/IPackageLoadingProgressCallback;)Z

    :cond_b4
    iget-object v3, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v3

    return-object v3
.end method

.method private adjustScanFlags(ILcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Landroid/os/UserHandle;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)I
    .registers 13

    invoke-static {p1, p2, p3, p4}, Lcom/android/server/pm/ScanPackageUtils;->adjustScanFlagsWithPackageSetting(ILcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Landroid/os/UserHandle;)I

    move-result p1

    const/high16 v0, 0x80000

    and-int/2addr v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    invoke-static {}, Lcom/android/server/pm/ScanPackageUtils;->getVendorPartitionVersion()I

    move-result v0

    const/16 v2, 0x1c

    if-ge v0, v2, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    move v0, v1

    :goto_15
    const/high16 v2, 0x20000

    and-int v3, p1, v2

    if-nez v3, :cond_6e

    invoke-interface {p5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isPrivileged()Z

    move-result v3

    if-nez v3, :cond_6e

    invoke-interface {p5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6e

    if-nez v0, :cond_6e

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4

    :try_start_2f
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v1, v1, v1}, Lcom/android/server/pm/Settings;->getSharedUserLPw(Ljava/lang/String;IIZ)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v1
    :try_end_3b
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_2f .. :try_end_3b} :catch_3f
    .catchall {:try_start_2f .. :try_end_3b} :catchall_3d

    move-object v3, v1

    goto :goto_40

    :catchall_3d
    move-exception v1

    goto :goto_6c

    :catch_3f
    move-exception v1

    :goto_40
    if-eqz v3, :cond_6a

    :try_start_42
    invoke-virtual {v3}, Lcom/android/server/pm/SharedUserSetting;->isPrivileged()Z

    move-result v1

    if-eqz v1, :cond_6a

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v5, "android"

    invoke-virtual {v1, v5}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    nop

    invoke-virtual {v1}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v5

    invoke-interface {p5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->compareSignatures([Landroid/content/pm/Signature;[Landroid/content/pm/Signature;)I

    move-result v5

    if-eqz v5, :cond_6a

    or-int/2addr p1, v2

    :cond_6a
    monitor-exit v4

    goto :goto_6e

    :goto_6c
    monitor-exit v4
    :try_end_6d
    .catchall {:try_start_42 .. :try_end_6d} :catchall_3d

    throw v1

    :cond_6e
    :goto_6e
    return p1
.end method

.method private assertOverlayIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    const/high16 v0, 0x10000

    and-int/2addr v0, p3

    const-string v1, "Overlay "

    if-eqz v0, :cond_ad

    and-int/lit8 v0, p2, 0x10

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/pm/PackageManagerService;->isOverlayMutable(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto/16 :goto_193

    :cond_19
    new-instance v0, Lcom/android/server/pm/PackageManagerException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is static and cannot be upgraded."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    const/high16 v0, 0x80000

    and-int/2addr v0, p3

    const-string v1, "). This will become an install error in a future release"

    const-string v2, "System overlay "

    const-string v3, "PackageManager"

    if-eqz v0, :cond_7b

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    invoke-static {}, Lcom/android/server/pm/ScanPackageUtils;->getVendorPartitionVersion()I

    move-result v4

    if-ge v0, v4, :cond_193

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " targets an SDK below the required SDK level of vendor overlays ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/android/server/pm/ScanPackageUtils;->getVendorPartitionVersion()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_193

    :cond_7b
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v4, :cond_193

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " targets an SDK below the required SDK level of system overlays ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_193

    :cond_ad
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v2, 0x1d

    if-ge v0, v2, :cond_f0

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v2, "android"

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    nop

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->comparePackageSignatures(Lcom/android/server/pm/PackageSetting;[Landroid/content/pm/Signature;)Z

    move-result v2

    if-eqz v2, :cond_cf

    goto :goto_f0

    :cond_cf
    new-instance v2, Lcom/android/server/pm/PackageManagerException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " must target Q or later, or be signed with the platform certificate"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_f0
    :goto_f0
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOverlayTargetOverlayableName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_193

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOverlayTarget()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    if-eqz v0, :cond_193

    nop

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->comparePackageSignatures(Lcom/android/server/pm/PackageSetting;[Landroid/content/pm/Signature;)Z

    move-result v2

    if-nez v2, :cond_193

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mOverlayConfigSignaturePackage:Ljava/lang/String;

    if-eqz v2, :cond_164

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mOverlayConfigSignaturePackage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    nop

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/pm/PackageManagerServiceUtils;->comparePackageSignatures(Lcom/android/server/pm/PackageSetting;[Landroid/content/pm/Signature;)Z

    move-result v3

    if-eqz v3, :cond_135

    goto :goto_193

    :cond_135
    new-instance v3, Lcom/android/server/pm/PackageManagerException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " signed with a different certificate than both the reference package and target "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOverlayTarget()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", and the overlay lacks <overlay android:targetName>"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_164
    new-instance v2, Lcom/android/server/pm/PackageManagerException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " and target "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOverlayTarget()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " signed with different certificates, and the overlay lacks <overlay android:targetName>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_193
    :goto_193
    return-void
.end method

.method private assertPackageIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    and-int/lit8 v0, p2, 0x40

    if-eqz v0, :cond_7

    invoke-static {p1}, Lcom/android/server/pm/ScanPackageUtils;->assertCodePolicy(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    :cond_7
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_215

    and-int/lit8 v0, p3, 0x10

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_15

    move v0, v1

    goto :goto_16

    :cond_15
    move v0, v2

    :goto_16
    and-int/lit16 v3, p3, 0x1000

    if-eqz v3, :cond_1b

    goto :goto_1c

    :cond_1b
    move v1, v2

    :goto_1c
    const/4 v2, -0x5

    if-nez v0, :cond_21

    if-eqz v1, :cond_2d

    :cond_21
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mApexManager:Lcom/android/server/pm/ApexManager;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/pm/ApexManager;->isApexPackage(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1f8

    :cond_2d
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/android/server/pm/KeySetManagerService;->assertScannedPackageValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4

    :try_start_3d
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "android"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8b

    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerService;->getCoreAndroidApplication()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    if-nez v5, :cond_52

    goto :goto_8b

    :cond_52
    const-string v5, "PackageManager"

    const-string v6, "*************************************************"

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "PackageManager"

    const-string v6, "Core android package being redefined.  Skipping."

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "PackageManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " codePath="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "PackageManager"

    const-string v6, "*************************************************"

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Lcom/android/server/pm/PackageManagerException;

    const-string v6, "Core android package being redefined.  Skipping."

    invoke-direct {v5, v2, v6}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_8b
    :goto_8b
    and-int/lit8 v5, p3, 0x4

    if-nez v5, :cond_c1

    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/utils/WatchedArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9e

    goto :goto_c1

    :cond_9e
    new-instance v5, Lcom/android/server/pm/PackageManagerException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Application package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " already installed.  Skipping duplicate."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_c1
    :goto_c1
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isStaticSharedLibrary()Z

    move-result v2

    if-eqz v2, :cond_e8

    and-int/lit8 v2, p3, 0x4

    if-nez v2, :cond_e2

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getManifestPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/utils/WatchedArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_da

    goto :goto_e2

    :cond_da
    new-instance v2, Lcom/android/server/pm/PackageManagerException;

    const-string v5, "Duplicate static shared lib provider package"

    invoke-direct {v2, v5}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_e2
    :goto_e2
    invoke-static {p1, p3}, Lcom/android/server/pm/ScanPackageUtils;->assertStaticSharedLibraryIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;I)V

    invoke-direct {p0, p1}, Lcom/android/server/pm/InstallPackageHelper;->assertStaticSharedLibraryVersionCodeIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    :cond_e8
    and-int/lit16 v2, p3, 0x80

    if-eqz v2, :cond_1d6

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/pm/PackageManagerService;->isExpectingBetter(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_116

    const-string v2, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Relax SCAN_REQUIRE_KNOWN requirement for package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1d6

    :cond_116
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    if-eqz v2, :cond_1a2

    sget-boolean v5, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v5, :cond_152

    const-string v5, "PackageManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Examining "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " and requiring known path "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_152
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_161

    goto :goto_1d6

    :cond_161
    new-instance v5, Lcom/android/server/pm/PackageManagerException;

    const/16 v6, -0x17

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Application package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " found at "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " but expected at "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "; ignoring."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_1a2
    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceStub;->get()Lcom/android/server/pm/PackageManagerServiceStub;

    move-result-object v5

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/PackageManagerServiceStub;->isPreinstallApp(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1b1

    goto :goto_1d6

    :cond_1b1
    new-instance v5, Lcom/android/server/pm/PackageManagerException;

    const/16 v6, -0x13

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Application package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " not found; ignoring."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_1d6
    :goto_1d6
    and-int/lit8 v2, p3, 0x4

    if-eqz v2, :cond_1e1

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    invoke-virtual {v2, p1}, Lcom/android/server/pm/resolution/ComponentResolver;->assertProvidersNotDefined(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    :cond_1e1
    invoke-static {p1}, Lcom/android/server/pm/ScanPackageUtils;->assertProcessesAreValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    invoke-direct {p0, p1}, Lcom/android/server/pm/InstallPackageHelper;->assertPackageWithSharedUserIdIsPrivileged(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOverlayTarget()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1f0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/pm/InstallPackageHelper;->assertOverlayIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)V

    :cond_1f0
    invoke-static {p1, p2}, Lcom/android/server/pm/ScanPackageUtils;->assertMinSignatureSchemeIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;I)V

    monitor-exit v4

    return-void

    :catchall_1f5
    move-exception v2

    monitor-exit v4
    :try_end_1f7
    .catchall {:try_start_3d .. :try_end_1f7} :catchall_1f5

    throw v2

    :cond_1f8
    new-instance v3, Lcom/android/server/pm/PackageManagerException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " is an APEX package and can\'t be installed as an APK."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v3

    :cond_215
    new-instance v0, Lcom/android/server/pm/PackageManagerException;

    const/4 v1, -0x2

    const-string v2, "Code and resource paths haven\'t been set correctly"

    invoke-direct {v0, v1, v2}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method private assertPackageWithSharedUserIdIsPrivileged(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isPrivileged()Z

    move-result v0

    if-nez v0, :cond_70

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_70

    const/4 v0, 0x0

    :try_start_d
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3, v3, v3}, Lcom/android/server/pm/Settings;->getSharedUserLPw(Ljava/lang/String;IIZ)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v1
    :try_end_1a
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_d .. :try_end_1a} :catch_1c

    move-object v0, v1

    goto :goto_1d

    :catch_1c
    move-exception v1

    :goto_1d
    if-eqz v0, :cond_70

    invoke-virtual {v0}, Lcom/android/server/pm/SharedUserSetting;->isPrivileged()Z

    move-result v1

    if-eqz v1, :cond_70

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    const-string v2, "android"

    invoke-virtual {v1, v2}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    nop

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/server/pm/PackageManagerServiceUtils;->comparePackageSignatures(Lcom/android/server/pm/PackageSetting;[Landroid/content/pm/Signature;)Z

    move-result v2

    if-eqz v2, :cond_3f

    goto :goto_70

    :cond_3f
    new-instance v2, Lcom/android/server/pm/PackageManagerException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Apps that share a user with a privileged app must themselves be marked as privileged. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " shares privileged user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_70
    :goto_70
    return-void
.end method

.method private assertStaticSharedLibraryVersionCodeIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    const-wide/high16 v0, -0x8000000000000000L

    const-wide v2, 0x7fffffffffffffffL

    move-object/from16 v4, p0

    iget-object v5, v4, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getStaticSharedLibName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/SharedLibrariesImpl;->getSharedLibraryInfos(Ljava/lang/String;)Lcom/android/server/utils/WatchedLongSparseArray;

    move-result-object v5

    if-eqz v5, :cond_55

    invoke-virtual {v5}, Lcom/android/server/utils/WatchedLongSparseArray;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_1a
    if-ge v7, v6, :cond_55

    invoke-virtual {v5, v7}, Lcom/android/server/utils/WatchedLongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/SharedLibraryInfo;

    invoke-virtual {v8}, Landroid/content/pm/SharedLibraryInfo;->getDeclaringPackage()Landroid/content/pm/VersionedPackage;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/pm/VersionedPackage;->getLongVersionCode()J

    move-result-wide v9

    invoke-virtual {v8}, Landroid/content/pm/SharedLibraryInfo;->getLongVersion()J

    move-result-wide v11

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getStaticSharedLibVersion()J

    move-result-wide v13

    cmp-long v11, v11, v13

    const-wide/16 v12, 0x1

    if-gez v11, :cond_3e

    add-long/2addr v12, v9

    invoke-static {v0, v1, v12, v13}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_50

    :cond_3e
    invoke-virtual {v8}, Landroid/content/pm/SharedLibraryInfo;->getLongVersion()J

    move-result-wide v14

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getStaticSharedLibVersion()J

    move-result-wide v16

    cmp-long v11, v14, v16

    if-lez v11, :cond_53

    sub-long v11, v9, v12

    invoke-static {v2, v3, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :goto_50
    add-int/lit8 v7, v7, 0x1

    goto :goto_1a

    :cond_53
    move-wide v2, v9

    move-wide v0, v9

    :cond_55
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v6

    cmp-long v6, v6, v0

    if-ltz v6, :cond_66

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v6

    cmp-long v6, v6, v2

    if-gtz v6, :cond_66

    return-void

    :cond_66
    new-instance v6, Lcom/android/server/pm/PackageManagerException;

    const-string v7, "Static shared lib version codes must be ordered as lib versions"

    invoke-direct {v6, v7}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v6
.end method

.method private canSkipForcedPackageVerification(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z
    .registers 7

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/security/VerityUtils;->hasFsverity(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    return v2

    :cond_10
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    const/4 v3, 0x0

    :goto_1b
    array-length v4, v1

    if-ge v3, v4, :cond_2a

    aget-object v4, v1, v3

    invoke-static {v4}, Lcom/android/internal/security/VerityUtils;->hasFsverity(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_27

    return v2

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_2a
    const/4 v2, 0x1

    return v2
.end method

.method private static cannotInstallWithBadPermissionGroups(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)Z
    .registers 3

    invoke-interface {p0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion()I

    move-result v0

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private checkNoAppStorageIsConsistent(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z
    .registers 8

    const/4 v0, 0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    nop

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getProperties()Ljava/util/Map;

    move-result-object v1

    const-string v2, "android.internal.PROPERTY_NO_APP_DATA_STORAGE"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManager$Property;

    nop

    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getProperties()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageManager$Property;

    const/4 v3, 0x0

    if-eqz v1, :cond_31

    invoke-virtual {v1}, Landroid/content/pm/PackageManager$Property;->getBoolean()Z

    move-result v4

    if-nez v4, :cond_26

    goto :goto_31

    :cond_26
    if-eqz v2, :cond_2f

    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->getBoolean()Z

    move-result v4

    if-eqz v4, :cond_2f

    goto :goto_30

    :cond_2f
    move v0, v3

    :goto_30
    return v0

    :cond_31
    :goto_31
    if-eqz v2, :cond_3b

    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->getBoolean()Z

    move-result v4

    if-nez v4, :cond_3a

    goto :goto_3b

    :cond_3a
    move v0, v3

    :cond_3b
    :goto_3b
    return v0
.end method

.method private cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V
    .registers 4

    iget-object v0, p1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v0

    if-lez v0, :cond_15

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v1, p1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Settings;->removeAppIdLPw(I)V

    :cond_15
    return-void
.end method

.method private commitPackageSettings(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;IZLcom/android/server/pm/ReconciledPackage;)V
    .registers 29

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v11, p5

    move/from16 v12, p6

    move-object/from16 v13, p7

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mCustomResolverComponentName:Landroid/content/ComponentName;

    if-eqz v0, :cond_2f

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mCustomResolverComponentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v8, v9}, Lcom/android/server/pm/PackageManagerService;->setUpCustomResolverActivity(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)V

    :cond_2f
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "android"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v8, v9}, Lcom/android/server/pm/PackageManagerService;->setPlatformPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)V

    :cond_40
    const/4 v15, 0x0

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v7

    :try_start_46
    iget-object v0, v13, Lcom/android/server/pm/ReconciledPackage;->mAllowedSharedLibraryInfos:Ljava/util/List;

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0
    :try_end_4c
    .catchall {:try_start_46 .. :try_end_4c} :catchall_229

    if-nez v0, :cond_a4

    :try_start_4e
    iget-object v0, v13, Lcom/android/server/pm/ReconciledPackage;->mAllowedSharedLibraryInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_54
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_58
    .catchall {:try_start_4e .. :try_end_58} :catchall_9f

    if-eqz v2, :cond_66

    :try_start_5a
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/SharedLibraryInfo;

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    invoke-virtual {v3, v2}, Lcom/android/server/pm/SharedLibrariesImpl;->commitSharedLibraryInfoLPw(Landroid/content/pm/SharedLibraryInfo;)V
    :try_end_65
    .catchall {:try_start_5a .. :try_end_65} :catchall_229

    goto :goto_54

    :cond_66
    nop

    :try_start_67
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/pm/ReconciledPackage;->getCombinedAvailablePackages()Ljava/util/Map;

    move-result-object v0
    :try_end_6b
    .catchall {:try_start_67 .. :try_end_6b} :catchall_9f

    move-object v6, v0

    :try_start_6c
    iget-object v2, v1, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;
    :try_end_6e
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_6c .. :try_end_6e} :catch_81
    .catchall {:try_start_6c .. :try_end_6e} :catchall_9f

    const/4 v5, 0x0

    const/4 v0, 0x0

    move-object/from16 v3, p1

    move-object/from16 v4, p3

    move-object/from16 v16, v6

    move-object v6, v0

    move-object/from16 v17, v7

    move-object/from16 v7, v16

    :try_start_7b
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/pm/SharedLibrariesImpl;->updateSharedLibrariesLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Ljava/util/Map;)V
    :try_end_7e
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_7b .. :try_end_7e} :catch_7f
    .catchall {:try_start_7b .. :try_end_7e} :catchall_225

    goto :goto_8e

    :catch_7f
    move-exception v0

    goto :goto_86

    :catch_81
    move-exception v0

    move-object/from16 v16, v6

    move-object/from16 v17, v7

    :goto_86
    :try_start_86
    const-string v2, "PackageManager"

    const-string/jumbo v3, "updateSharedLibrariesLPr failed: "

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_8e
    and-int/lit8 v0, v11, 0x10

    if-nez v0, :cond_9c

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    move-object/from16 v2, v16

    invoke-virtual {v0, v8, v9, v2}, Lcom/android/server/pm/SharedLibrariesImpl;->updateAllSharedLibrariesLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object v0

    move-object v15, v0

    goto :goto_a6

    :cond_9c
    move-object/from16 v2, v16

    goto :goto_a6

    :catchall_9f
    move-exception v0

    move-object/from16 v17, v7

    goto/16 :goto_226

    :cond_a4
    move-object/from16 v17, v7

    :goto_a6
    monitor-exit v17
    :try_end_a7
    .catchall {:try_start_86 .. :try_end_a7} :catchall_225

    iget-object v0, v13, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    if-eqz v0, :cond_af

    iget-object v0, v13, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput-object v15, v0, Lcom/android/server/pm/PackageInstalledInfo;->mLibraryConsumers:Ljava/util/ArrayList;

    :cond_af
    and-int/lit8 v0, v11, 0x10

    if-eqz v0, :cond_b4

    goto :goto_c7

    :cond_b4
    and-int/lit16 v0, v11, 0x400

    if-eqz v0, :cond_b9

    goto :goto_c7

    :cond_b9
    and-int/lit16 v0, v11, 0x800

    if-eqz v0, :cond_be

    goto :goto_c7

    :cond_be
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    invoke-interface {v0, v14}, Lcom/android/server/pm/Computer;->checkPackageFrozen(Ljava/lang/String;)V

    :goto_c7
    iget-object v0, v13, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    if-eqz v0, :cond_d3

    iget-object v0, v13, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    iget-boolean v0, v0, Lcom/android/server/pm/PrepareResult;->mReplace:Z

    if-eqz v0, :cond_d3

    const/4 v0, 0x1

    goto :goto_d4

    :cond_d3
    const/4 v0, 0x0

    :goto_d4
    move v4, v0

    if-eqz v15, :cond_ff

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getStaticSharedLibName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_df

    if-eqz v4, :cond_ff

    :cond_df
    const/4 v0, 0x0

    :goto_e0
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v0, v5, :cond_ff

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v2

    const-string/jumbo v3, "update lib"

    invoke-virtual {v6, v7, v2, v3}, Lcom/android/server/pm/PackageManagerService;->killApplication(Ljava/lang/String;ILjava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e0

    :cond_ff
    const-string/jumbo v0, "updateSettings"

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v5

    :try_start_10d
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v9, v8}, Lcom/android/server/pm/Settings;->insertPackageSettingLPw(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v8}, Lcom/android/server/utils/WatchedArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11f
    .catchall {:try_start_10d .. :try_end_11f} :catchall_21c

    const/high16 v0, 0x800000

    and-int/2addr v0, v11

    if-eqz v0, :cond_131

    :try_start_124
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mApexManager:Lcom/android/server/pm/ApexManager;

    invoke-virtual {v0, v8}, Lcom/android/server/pm/ApexManager;->registerApkInApex(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    :try_end_129
    .catchall {:try_start_124 .. :try_end_129} :catchall_12a

    goto :goto_131

    :catchall_12a
    move-exception v0

    move-object/from16 v1, p2

    move/from16 v18, v4

    goto/16 :goto_221

    :cond_131
    :goto_131
    :try_start_131
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v0

    move-object v6, v0

    invoke-virtual {v6, v8}, Lcom/android/server/pm/KeySetManagerService;->addScannedPackageLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    move-object v7, v0

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mComponentResolver:Lcom/android/server/pm/resolution/ComponentResolver;

    iget-object v2, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSetupWizardPackage:Ljava/lang/String;

    invoke-virtual {v0, v8, v12, v2, v7}, Lcom/android/server/pm/resolution/ComponentResolver;->addAllComponents(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ZLjava/lang/String;Lcom/android/server/pm/Computer;)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    invoke-virtual {v0, v7, v9, v4}, Lcom/android/server/pm/AppsFilterImpl;->addPackage(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;Z)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v8}, Lcom/android/server/pm/PackageManagerService;->addAllPackageProperties(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    :try_end_15b
    .catchall {:try_start_131 .. :try_end_15b} :catchall_21c

    if-eqz v10, :cond_16c

    :try_start_15d
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    if-nez v0, :cond_164

    goto :goto_16c

    :cond_164
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    invoke-interface {v0, v10, v9}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->migrateState(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/PackageStateInternal;)V
    :try_end_16b
    .catchall {:try_start_15d .. :try_end_16b} :catchall_12a

    goto :goto_173

    :cond_16c
    :goto_16c
    :try_start_16c
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mDomainVerificationManager:Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;

    invoke-interface {v0, v9}, Lcom/android/server/pm/verify/domain/DomainVerificationManagerInternal;->addPackage(Lcom/android/server/pm/pkg/PackageStateInternal;)V

    :goto_173
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getInstrumentations()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v0
    :try_end_17b
    .catchall {:try_start_16c .. :try_end_17b} :catchall_21c

    move v2, v0

    const/4 v0, 0x0

    const/4 v3, 0x0

    move/from16 v18, v4

    move v4, v3

    move-object v3, v0

    :goto_182
    if-ge v4, v2, :cond_1c6

    :try_start_184
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getInstrumentations()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/pkg/component/ParsedInstrumentation;

    move/from16 v19, v2

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/server/pm/pkg/component/ComponentMutateUtils;->setPackageName(Lcom/android/server/pm/pkg/component/ParsedComponent;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    move-object/from16 v20, v6

    invoke-interface {v0}, Lcom/android/server/pm/pkg/component/ParsedInstrumentation;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v2, v6, v0}, Lcom/android/server/pm/PackageManagerService;->addInstrumentation(Landroid/content/ComponentName;Lcom/android/server/pm/pkg/component/ParsedInstrumentation;)V

    if-eqz v12, :cond_1bb

    if-nez v3, :cond_1af

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v6, 0x100

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v3, v2

    goto :goto_1b4

    :cond_1af
    const/16 v2, 0x20

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1b4
    invoke-interface {v0}, Lcom/android/server/pm/pkg/component/ParsedInstrumentation;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1bb
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, v19

    move-object/from16 v6, v20

    goto :goto_182

    :catchall_1c2
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_221

    :cond_1c6
    move/from16 v19, v2

    move-object/from16 v20, v6

    if-eqz v3, :cond_1e8

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v0, :cond_1e8

    const-string v0, "PackageManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  Instrumentation: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1e8
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getProtectedBroadcasts()Ljava/util/List;

    move-result-object v0

    move-object v2, v0

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_204

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v0, Lcom/android/server/pm/PackageManagerService;->mProtectedBroadcasts:Landroid/util/ArraySet;

    monitor-enter v6
    :try_end_1f8
    .catchall {:try_start_184 .. :try_end_1f8} :catchall_1c2

    :try_start_1f8
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mProtectedBroadcasts:Landroid/util/ArraySet;

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    monitor-exit v6

    goto :goto_204

    :catchall_201
    move-exception v0

    monitor-exit v6
    :try_end_203
    .catchall {:try_start_1f8 .. :try_end_203} :catchall_201

    :try_start_203
    throw v0

    :cond_204
    :goto_204
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;
    :try_end_208
    .catchall {:try_start_203 .. :try_end_208} :catchall_1c2

    and-int/lit16 v6, v11, 0x2000

    if-eqz v6, :cond_20e

    const/4 v6, 0x1

    goto :goto_20f

    :cond_20e
    const/4 v6, 0x0

    :goto_20f
    move-object/from16 v1, p2

    :try_start_211
    invoke-interface {v0, v8, v6, v1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onPackageAdded(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ZLcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    monitor-exit v5
    :try_end_215
    .catchall {:try_start_211 .. :try_end_215} :catchall_223

    const-wide/32 v2, 0x40000

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :catchall_21c
    move-exception v0

    move-object/from16 v1, p2

    move/from16 v18, v4

    :goto_221
    :try_start_221
    monitor-exit v5
    :try_end_222
    .catchall {:try_start_221 .. :try_end_222} :catchall_223

    throw v0

    :catchall_223
    move-exception v0

    goto :goto_221

    :catchall_225
    move-exception v0

    :goto_226
    move-object/from16 v1, p2

    goto :goto_22e

    :catchall_229
    move-exception v0

    move-object/from16 v1, p2

    move-object/from16 v17, v7

    :goto_22e
    :try_start_22e
    monitor-exit v17
    :try_end_22f
    .catchall {:try_start_22e .. :try_end_22f} :catchall_230

    throw v0

    :catchall_230
    move-exception v0

    goto :goto_22e
.end method

.method private commitPackagesLocked(Lcom/android/server/pm/CommitRequest;)V
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v2, Lcom/android/server/pm/CommitRequest;->mReconciledPackages:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/android/server/pm/ReconciledPackage;

    iget-object v5, v4, Lcom/android/server/pm/ReconciledPackage;->mScanResult:Lcom/android/server/pm/ScanResult;

    iget-object v6, v5, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v7, v6, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    iget-object v15, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    new-instance v0, Lcom/android/server/pm/RemovePackageHelper;

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v0, v8}, Lcom/android/server/pm/RemovePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    move-object v13, v0

    new-instance v8, Lcom/android/server/pm/DeletePackageHelper;

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v8, v0}, Lcom/android/server/pm/DeletePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    iget-object v0, v4, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    iget-boolean v0, v0, Lcom/android/server/pm/PrepareResult;->mReplace:Z

    if-eqz v0, :cond_156

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v0, v14}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    invoke-interface {v10}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v9

    iget-object v0, v4, Lcom/android/server/pm/ReconciledPackage;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v12, v2, Lcom/android/server/pm/CommitRequest;->mAllUsers:[I

    invoke-virtual {v0, v9, v12}, Lcom/android/server/pm/PackageSetting;->setFirstInstallTimeFromReplaced(Lcom/android/server/pm/pkg/PackageStateInternal;[I)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v0, v11, v12}, Lcom/android/server/pm/PackageSetting;->setLastUpdateTime(J)Lcom/android/server/pm/PackageSetting;

    iget-object v0, v15, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v12}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v12

    move-object/from16 v18, v3

    iget-object v3, v4, Lcom/android/server/pm/ReconciledPackage;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    move-object/from16 v19, v5

    iget-object v5, v2, Lcom/android/server/pm/CommitRequest;->mAllUsers:[I

    move-object/from16 v20, v6

    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v6}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v6

    invoke-virtual {v11, v12, v3, v5, v6}, Lcom/android/server/pm/AppsFilterImpl;->getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILcom/android/server/utils/WatchedArrayMap;)Landroid/util/SparseArray;

    move-result-object v3

    iput-object v3, v0, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastAllowList:Landroid/util/SparseArray;

    iget-object v0, v4, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    iget-boolean v0, v0, Lcom/android/server/pm/PrepareResult;->mSystem:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_c2

    const/4 v5, 0x1

    invoke-virtual {v13, v10, v5}, Lcom/android/server/pm/RemovePackageHelper;->removePackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Z)V

    invoke-direct {v1, v10}, Lcom/android/server/pm/InstallPackageHelper;->disableSystemPackageLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v0

    if-nez v0, :cond_b9

    iget-object v0, v15, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    new-instance v3, Lcom/android/server/pm/FileInstallArgs;

    invoke-interface {v10}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getPrimaryCpuAbi(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getSecondaryCpuAbi(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v3, v6, v11, v12}, Lcom/android/server/pm/FileInstallArgs;-><init>(Ljava/lang/String;[Ljava/lang/String;Lcom/android/server/pm/PackageManagerService;)V

    iput-object v3, v0, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/InstallArgs;

    move-object/from16 v16, v13

    const/4 v3, 0x0

    goto/16 :goto_160

    :cond_b9
    iget-object v0, v15, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iput-object v3, v0, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/InstallArgs;

    move-object/from16 v16, v13

    const/4 v3, 0x0

    goto/16 :goto_160

    :cond_c2
    const/4 v5, 0x1

    :try_start_c3
    iget-object v0, v4, Lcom/android/server/pm/ReconciledPackage;->mDeletePackageAction:Lcom/android/server/pm/DeletePackageAction;

    const/4 v11, 0x1

    iget-object v12, v2, Lcom/android/server/pm/CommitRequest;->mAllUsers:[I
    :try_end_c8
    .catch Lcom/android/server/pm/SystemDeleteException; {:try_start_c3 .. :try_end_c8} :catch_d9

    const/4 v6, 0x0

    move-object/from16 v17, v9

    move-object v9, v0

    move-object/from16 v21, v10

    move-object v10, v14

    const/4 v3, 0x0

    move-object/from16 v16, v13

    move v13, v6

    :try_start_d3
    invoke-virtual/range {v8 .. v13}, Lcom/android/server/pm/DeletePackageHelper;->executeDeletePackageLIF(Lcom/android/server/pm/DeletePackageAction;Ljava/lang/String;Z[IZ)V
    :try_end_d6
    .catch Lcom/android/server/pm/SystemDeleteException; {:try_start_d3 .. :try_end_d6} :catch_d7

    goto :goto_e7

    :catch_d7
    move-exception v0

    goto :goto_e1

    :catch_d9
    move-exception v0

    move-object/from16 v17, v9

    move-object/from16 v21, v10

    move-object/from16 v16, v13

    const/4 v3, 0x0

    :goto_e1
    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-boolean v6, v6, Lcom/android/server/pm/PackageManagerService;->mIsEngBuild:Z

    if-nez v6, :cond_14e

    :goto_e7
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v6, v4, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    iget-object v6, v6, Lcom/android/server/pm/PrepareResult;->mExistingPackage:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    iget-object v6, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget v6, v6, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    and-int/2addr v6, v5

    if-nez v6, :cond_120

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getOldCodePaths()Ljava/util/Set;

    move-result-object v6

    if-nez v6, :cond_10a

    new-instance v9, Landroid/util/ArraySet;

    invoke-direct {v9}, Landroid/util/ArraySet;-><init>()V

    move-object v6, v9

    :cond_10a
    new-array v9, v5, [Ljava/lang/String;

    invoke-interface/range {v21 .. v21}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v3

    invoke-static {v6, v9}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    invoke-interface/range {v21 .. v21}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v9}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    invoke-virtual {v0, v6}, Lcom/android/server/pm/PackageSetting;->setOldCodePaths(Ljava/util/Set;)Lcom/android/server/pm/PackageSetting;

    goto :goto_124

    :cond_120
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/android/server/pm/PackageSetting;->setOldCodePaths(Ljava/util/Set;)Lcom/android/server/pm/PackageSetting;

    :goto_124
    iget-object v6, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v6, v6, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    if-ne v6, v5, :cond_160

    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v6

    if-eqz v6, :cond_160

    iget-object v9, v15, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_14a

    move v12, v5

    goto :goto_14b

    :cond_14a
    move v12, v3

    :goto_14b
    iput-boolean v12, v9, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedForAllUsers:Z

    goto :goto_160

    :cond_14e
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v5, "Unexpected failure"

    invoke-direct {v3, v5, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :cond_156
    move-object/from16 v18, v3

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    move-object/from16 v16, v13

    const/4 v3, 0x0

    const/4 v5, 0x1

    :cond_160
    :goto_160
    iget-object v0, v2, Lcom/android/server/pm/CommitRequest;->mAllUsers:[I

    invoke-virtual {v1, v4, v0}, Lcom/android/server/pm/InstallPackageHelper;->commitReconciledScanResultLocked(Lcom/android/server/pm/ReconciledPackage;[I)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    iget-object v6, v2, Lcom/android/server/pm/CommitRequest;->mAllUsers:[I

    invoke-direct {v1, v0, v4, v6, v15}, Lcom/android/server/pm/InstallPackageHelper;->updateSettingsLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/ReconciledPackage;[ILcom/android/server/pm/PackageInstalledInfo;)V

    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v6, v14}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v6

    if-eqz v6, :cond_186

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v9, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v9}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v9

    invoke-virtual {v6, v9, v5}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v9

    iput-object v9, v15, Lcom/android/server/pm/PackageInstalledInfo;->mNewUsers:[I

    invoke-virtual {v6, v3}, Lcom/android/server/pm/PackageSetting;->setUpdateAvailable(Z)Lcom/android/server/pm/PackageSetting;

    :cond_186
    iget v3, v15, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    if-ne v3, v5, :cond_196

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v15, Lcom/android/server/pm/PackageInstalledInfo;->mNewUsers:[I

    invoke-virtual {v3, v6, v5}, Lcom/android/server/pm/PackageManagerService;->updateSequenceNumberLP(Lcom/android/server/pm/PackageSetting;[I)V

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v3, v14}, Lcom/android/server/pm/PackageManagerService;->updateInstantAppInstallerLocked(Ljava/lang/String;)V

    :cond_196
    move-object/from16 v3, v18

    goto/16 :goto_e

    :cond_19a
    invoke-static {}, Landroid/app/ApplicationPackageManager;->invalidateGetPackagesForUidCache()V

    return-void
.end method

.method private decompressPackage(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 8

    invoke-static {p2}, Lcom/android/server/pm/PackageManagerServiceUtils;->compressedFileExists(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_24

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_COMPRESSION:Z

    if-eqz v0, :cond_23

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No files to decompress at: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "PackageManager"

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_23
    return-object v1

    :cond_24
    nop

    invoke-static {v1}, Landroid/os/Environment;->getDataAppDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->getNextCodePath(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p2, v0, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->decompressFiles(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_38

    invoke-static {v0, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->extractNativeBinaries(Ljava/io/File;Ljava/lang/String;)I

    move-result v2

    :cond_38
    if-ne v2, v3, :cond_64

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->isSystemReady()Z

    move-result v1

    if-nez v1, :cond_59

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    if-nez v1, :cond_51

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v1, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    :cond_51
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mReleaseOnSystemReady:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_63

    :cond_59
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/android/internal/content/F2fsUtils;->releaseCompressedBlocks(Landroid/content/ContentResolver;Ljava/io/File;)V

    nop

    :goto_63
    return-object v0

    :cond_64
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_6b

    return-object v1

    :cond_6b
    new-instance v3, Lcom/android/server/pm/RemovePackageHelper;

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v3, v4}, Lcom/android/server/pm/RemovePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-virtual {v3, v0}, Lcom/android/server/pm/RemovePackageHelper;->removeCodePathLI(Ljava/io/File;)V

    return-object v1
.end method

.method private disableStubPackage(Lcom/android/server/pm/DeletePackageAction;Lcom/android/server/pm/PackageSetting;[I)V
    .registers 11

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {p2}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v1, p1, Lcom/android/server/pm/DeletePackageAction;->mUser:Landroid/os/UserHandle;

    const/4 v2, -0x1

    if-nez v1, :cond_15

    move v1, v2

    goto :goto_1b

    :cond_15
    iget-object v1, p1, Lcom/android/server/pm/DeletePackageAction;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    :goto_1b
    const-string v3, "android"

    const/4 v4, 0x2

    if-ne v1, v2, :cond_2c

    array-length v2, p3

    const/4 v5, 0x0

    :goto_22
    if-ge v5, v2, :cond_31

    aget v6, p3, v5

    invoke-virtual {v0, v4, v6, v3}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_22

    :cond_2c
    if-ltz v1, :cond_31

    invoke-virtual {v0, v4, v1, v3}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    :cond_31
    return-void
.end method

.method private disableSystemPackageLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z
    .registers 5

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/pm/Settings;->disableSystemPackageLPw(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private doesSignatureMatchForPermissions(Ljava/lang/String;Lcom/android/server/pm/parsing/pkg/ParsedPackage;I)Z
    .registers 11

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v1, p1}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3, v1}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v3

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_5 .. :try_end_1e} :catchall_67

    if-nez v1, :cond_23

    sget-object v0, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    goto :goto_27

    :cond_23
    invoke-virtual {v1}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v0

    :goto_27
    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-virtual {v2, v1, v3, p3}, Lcom/android/server/pm/KeySetManagerService;->shouldCheckUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/SharedUserApi;I)Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-virtual {v2, v1, p2}, Lcom/android/server/pm/KeySetManagerService;->checkUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v4

    return v4

    :cond_3c
    nop

    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    const/4 v5, 0x4

    invoke-virtual {v0, v4, v5}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_4a

    return v6

    :cond_4a
    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v4

    invoke-virtual {v4, v0, v5}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v4

    if-eqz v4, :cond_65

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4

    :try_start_59
    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/android/server/pm/PackageSetting;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/server/pm/PackageSetting;

    monitor-exit v4

    return v6

    :catchall_62
    move-exception v5

    monitor-exit v4
    :try_end_64
    .catchall {:try_start_59 .. :try_end_64} :catchall_62

    throw v5

    :cond_65
    const/4 v4, 0x0

    return v4

    :catchall_67
    move-exception v1

    :try_start_68
    monitor-exit v0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw v1
.end method

.method private enableRestrictedSettings(Ljava/lang/String;I)V
    .registers 11

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v2, :cond_27

    aget v4, v1, v3

    invoke-static {v4, p2}, Landroid/os/UserHandle;->getUid(II)I

    move-result v5

    const/16 v6, 0x77

    const/4 v7, 0x2

    invoke-virtual {v0, v6, v5, p1, v7}, Landroid/app/AppOpsManager;->setMode(IILjava/lang/String;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_27
    return-void
.end method

.method private executePostCommitSteps(Lcom/android/server/pm/CommitRequest;)V
    .registers 28

    move-object/from16 v0, p0

    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    move-object/from16 v2, p1

    iget-object v3, v2, Lcom/android/server/pm/CommitRequest;->mReconciledPackages:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/ReconciledPackage;

    iget-object v5, v4, Lcom/android/server/pm/ReconciledPackage;->mScanResult:Lcom/android/server/pm/ScanResult;

    iget-object v5, v5, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget v5, v5, Lcom/android/server/pm/ScanRequest;->mScanFlags:I

    and-int/lit16 v5, v5, 0x2000

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_2d

    move v5, v6

    goto :goto_2e

    :cond_2d
    move v5, v7

    :goto_2e
    iget-object v8, v4, Lcom/android/server/pm/ReconciledPackage;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v8}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v8

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v13

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    if-eqz v9, :cond_48

    invoke-static {v13}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_48

    move v9, v6

    goto :goto_49

    :cond_48
    move v9, v7

    :goto_49
    move/from16 v16, v9

    if-eqz v16, :cond_72

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    invoke-virtual {v9, v13}, Landroid/os/incremental/IncrementalManager;->openStorage(Ljava/lang/String;)Landroid/os/incremental/IncrementalStorage;

    move-result-object v9

    if-eqz v9, :cond_59

    invoke-virtual {v1, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_72

    :cond_59
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Install: null storage for incremental package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_72
    :goto_72
    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v9, v8, v7}, Lcom/android/server/pm/AppDataHelper;->prepareAppDataPostCommitLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;I)V

    iget-object v9, v4, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    iget-boolean v9, v9, Lcom/android/server/pm/PrepareResult;->mClearCodeCache:Z

    if-eqz v9, :cond_85

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    const/4 v10, -0x1

    const/16 v11, 0x27

    invoke-virtual {v9, v8, v10, v11}, Lcom/android/server/pm/AppDataHelper;->clearAppDataLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)V

    :cond_85
    iget-object v9, v4, Lcom/android/server/pm/ReconciledPackage;->mPrepareResult:Lcom/android/server/pm/PrepareResult;

    iget-boolean v9, v9, Lcom/android/server/pm/PrepareResult;->mReplace:Z

    if-eqz v9, :cond_9c

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v10, v11, v12}, Lcom/android/server/pm/dex/DexManager;->notifyPackageUpdated(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    :cond_9c
    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mArtManagerService:Lcom/android/server/pm/dex/ArtManagerService;

    iget-object v10, v0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v11, v11, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v11}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v11

    invoke-virtual {v10, v11}, Lcom/android/server/pm/PackageManagerService;->resolveUserIds(I)[I

    move-result-object v10

    invoke-virtual {v9, v8, v10, v6}, Lcom/android/server/pm/dex/ArtManagerService;->prepareAppProfiles(Lcom/android/server/pm/parsing/pkg/AndroidPackage;[IZ)V

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    iget-object v10, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget v10, v10, Lcom/android/server/pm/InstallArgs;->mInstallScenario:I

    invoke-virtual {v9, v10}, Lcom/android/server/pm/dex/DexManager;->getCompilationReasonForInstallScenario(I)I

    move-result v12

    iget-object v9, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget v9, v9, Lcom/android/server/pm/InstallArgs;->mInstallReason:I

    const/4 v10, 0x2

    if-eq v9, v10, :cond_ca

    iget-object v9, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget v9, v9, Lcom/android/server/pm/InstallArgs;->mInstallReason:I

    const/4 v10, 0x3

    if-ne v9, v10, :cond_c8

    goto :goto_ca

    :cond_c8
    move v9, v7

    goto :goto_cb

    :cond_ca
    :goto_ca
    move v9, v6

    :goto_cb
    move/from16 v17, v9

    nop

    if-eqz v17, :cond_d3

    const/16 v9, 0x800

    goto :goto_d4

    :cond_d3
    move v9, v7

    :goto_d4
    or-int/lit16 v11, v9, 0x404

    new-instance v15, Lcom/android/server/pm/dex/DexoptOptions;

    invoke-direct {v15, v14, v12, v11}, Lcom/android/server/pm/dex/DexoptOptions;-><init>(Ljava/lang/String;II)V

    if-eqz v5, :cond_eb

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    const-string v10, "instant_app_dexopt_enabled"

    invoke-static {v9, v10, v7}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v9

    if-eqz v9, :cond_fa

    :cond_eb
    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isDebuggable()Z

    move-result v9

    if-nez v9, :cond_fa

    if-nez v16, :cond_fa

    invoke-virtual {v15}, Lcom/android/server/pm/dex/DexoptOptions;->isCompilationEnabled()Z

    move-result v9

    if-eqz v9, :cond_fa

    goto :goto_fb

    :cond_fa
    move v6, v7

    :goto_fb
    if-eqz v6, :cond_199

    const-string/jumbo v9, "pm.precompile_layouts"

    invoke-static {v9, v7}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    const-wide/32 v9, 0x40000

    if-eqz v7, :cond_116

    const-string v7, "compileLayouts"

    invoke-static {v9, v10, v7}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-object v7, v0, Lcom/android/server/pm/InstallPackageHelper;->mViewCompiler:Lcom/android/server/pm/dex/ViewCompiler;

    invoke-virtual {v7, v8}, Lcom/android/server/pm/dex/ViewCompiler;->compileLayouts(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    :cond_116
    iget-object v7, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v7, v7, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    invoke-virtual {v7}, Lcom/android/server/pm/OriginInfo;->getTiming()Lcom/android/server/pm/InstallationTiming;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/pm/InstallationTiming;->setDexoptStarted()V

    const-string v7, "dexopt"

    invoke-static {v9, v10, v7}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-object v7, v4, Lcom/android/server/pm/ReconciledPackage;->mScanResult:Lcom/android/server/pm/ScanResult;

    iget-boolean v9, v7, Lcom/android/server/pm/ScanResult;->mExistingSettingCopied:Z

    if-eqz v9, :cond_131

    iget-object v9, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v9, v9, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    goto :goto_133

    :cond_131
    iget-object v9, v7, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    :goto_133
    if-nez v9, :cond_13a

    iget-object v9, v4, Lcom/android/server/pm/ReconciledPackage;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    move-object/from16 v20, v9

    goto :goto_13c

    :cond_13a
    move-object/from16 v20, v9

    :goto_13c
    iget-object v9, v4, Lcom/android/server/pm/ReconciledPackage;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v9}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->isUpdatedSystemApp()Z

    move-result v10

    invoke-virtual/range {v20 .. v20}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v9

    invoke-virtual {v9, v10}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->setUpdatedSystemApp(Z)Lcom/android/server/pm/pkg/PackageStateUnserialized;

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mPackageDexOptimizer:Lcom/android/server/pm/PackageDexOptimizer;

    const/16 v21, 0x0

    iget-object v2, v0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2, v8}, Lcom/android/server/pm/PackageManagerService;->getOrCreateCompilerPackageStats(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Lcom/android/server/pm/CompilerStats$PackageStats;

    move-result-object v2

    move-object/from16 v22, v3

    iget-object v3, v0, Lcom/android/server/pm/InstallPackageHelper;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    invoke-virtual {v3, v14}, Lcom/android/server/pm/dex/DexManager;->getPackageUseInfoOrDefault(Ljava/lang/String;)Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;

    move-result-object v3

    const-wide/32 v18, 0x40000

    move/from16 v23, v10

    move-object v10, v8

    move/from16 v24, v11

    move-object/from16 v11, v20

    move/from16 v25, v12

    move-object/from16 v12, v21

    move-object/from16 v21, v13

    move-object v13, v2

    move-object v2, v14

    move-object v14, v3

    invoke-virtual/range {v9 .. v15}, Lcom/android/server/pm/PackageDexOptimizer;->performDexOpt(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;[Ljava/lang/String;Lcom/android/server/pm/CompilerStats$PackageStats;Lcom/android/server/pm/dex/PackageDexUsage$PackageUseInfo;Lcom/android/server/pm/dex/DexoptOptions;)I

    invoke-static/range {v18 .. v19}, Landroid/os/Trace;->traceEnd(J)V

    iget-object v3, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v3, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    invoke-virtual {v3}, Lcom/android/server/pm/OriginInfo;->getTiming()Lcom/android/server/pm/InstallationTiming;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/pm/InstallationTiming;->setDexoptFinished()V

    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceStub;->get()Lcom/android/server/pm/PackageManagerServiceStub;

    move-result-object v3

    iget-object v9, v0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v4, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v10, v10, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v10}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v10

    invoke-virtual {v9, v10}, Lcom/android/server/pm/PackageManagerService;->resolveUserIds(I)[I

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Lcom/android/server/pm/PackageManagerServiceStub;->asyncDexMetadataDexopt(Lcom/android/server/pm/parsing/pkg/AndroidPackage;[I)V

    goto :goto_1a2

    :cond_199
    move-object/from16 v22, v3

    move/from16 v24, v11

    move/from16 v25, v12

    move-object/from16 v21, v13

    move-object v2, v14

    :goto_1a2
    invoke-static {}, Lcom/android/server/pm/BackgroundDexOptService;->getService()Lcom/android/server/pm/BackgroundDexOptService;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/android/server/pm/BackgroundDexOptService;->notifyPackageChanged(Ljava/lang/String;)V

    invoke-direct {v0, v4}, Lcom/android/server/pm/InstallPackageHelper;->notifyPackageChangeObserversOnUpdate(Lcom/android/server/pm/ReconciledPackage;)V

    move-object/from16 v2, p1

    move-object/from16 v3, v22

    goto/16 :goto_13

    :cond_1b2
    invoke-static {v1}, Lcom/android/server/pm/PackageManagerServiceUtils;->waitForNativeBinariesExtractionForIncremental(Landroid/util/ArraySet;)V

    return-void
.end method

.method private freezePackageForInstall(Ljava/lang/String;IILjava/lang/String;)Lcom/android/server/pm/PackageFreezer;
    .registers 7

    and-int/lit16 v0, p3, 0x1000

    if-eqz v0, :cond_c

    new-instance v0, Lcom/android/server/pm/PackageFreezer;

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/pm/PackageFreezer;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    return-object v0

    :cond_c
    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, p1, p2, p4}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;ILjava/lang/String;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v0

    return-object v0
.end method

.method private freezePackageForInstall(Ljava/lang/String;ILjava/lang/String;)Lcom/android/server/pm/PackageFreezer;
    .registers 5

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/server/pm/InstallPackageHelper;->freezePackageForInstall(Ljava/lang/String;IILjava/lang/String;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v0

    return-object v0
.end method

.method private getOriginalPackageLocked(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;
    .registers 10

    invoke-static {p1, p2}, Lcom/android/server/pm/ScanPackageUtils;->isPackageRenamed(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOriginalPackages()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_12
    if-ltz v0, :cond_c3

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getOriginalPackages()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    if-eqz v2, :cond_bf

    invoke-direct {p0, v2, p1}, Lcom/android/server/pm/InstallPackageHelper;->verifyPackageUpdateLPr(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v3

    if-nez v3, :cond_30

    goto/16 :goto_bf

    :cond_30
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3, v2}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v3

    const-string v4, "PackageManager"

    if-eqz v3, :cond_92

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3, v2}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v3

    iget-object v3, v3, Lcom/android/server/pm/SharedUserSetting;->name:Ljava/lang/String;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_91

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to migrate data from "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": old shared user settings name "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " differs from "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_bf

    :cond_91
    goto :goto_be

    :cond_92
    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_UPGRADE:Z

    if-eqz v1, :cond_be

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Renaming new package "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " to old name "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_be
    :goto_be
    return-object v2

    :cond_bf
    :goto_bf
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_12

    :cond_c3
    return-object v1
.end method

.method private getUnknownSourcesSettings()I
    .registers 5

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "install_non_market_apps"

    const/4 v2, -0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    return v0
.end method

.method private installApexPackages(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a3

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    :try_start_15
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v3, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v3, v3, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    const/16 v5, -0x6e

    if-eqz v4, :cond_6f

    array-length v6, v4

    if-ne v6, v1, :cond_47

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerServiceInjector;->getScanningPackageParser()Lcom/android/server/pm/parsing/PackageParser2;

    move-result-object v1
    :try_end_2e
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_15 .. :try_end_2e} :catch_8c

    :try_start_2e
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mApexManager:Lcom/android/server/pm/ApexManager;

    aget-object v0, v4, v0

    invoke-virtual {v5, v0, v1}, Lcom/android/server/pm/ApexManager;->installPackage(Ljava/io/File;Lcom/android/server/pm/parsing/PackageParser2;)V
    :try_end_35
    .catchall {:try_start_2e .. :try_end_35} :catchall_3b

    if-eqz v1, :cond_3a

    :try_start_37
    invoke-virtual {v1}, Lcom/android/server/pm/parsing/PackageParser2;->close()V
    :try_end_3a
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_37 .. :try_end_3a} :catch_8c

    :cond_3a
    goto :goto_94

    :catchall_3b
    move-exception v0

    if-eqz v1, :cond_46

    :try_start_3e
    invoke-virtual {v1}, Lcom/android/server/pm/parsing/PackageParser2;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v5

    :try_start_43
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw v0

    :cond_47
    new-instance v0, Lcom/android/server/pm/PackageManagerException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Expected exactly one .apex file under "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " got: "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v6, v4

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v5, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_6f
    new-instance v0, Lcom/android/server/pm/PackageManagerException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " is not a directory"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v5, v1}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_8c
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_43 .. :try_end_8c} :catch_8c

    :catch_8c
    move-exception v0

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    const-string v3, "APEX installation failed"

    invoke-virtual {v1, v3, v0}, Lcom/android/server/pm/PackageInstalledInfo;->setError(Ljava/lang/String;Lcom/android/server/pm/PackageManagerException;)V

    :goto_94
    invoke-static {}, Lcom/android/server/pm/PackageManagerService;->invalidatePackageInfoCache()V

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v3, v3, Lcom/android/server/pm/InstallArgs;->mObserver:Landroid/content/pm/IPackageInstallObserver2;

    invoke-virtual {v0, v1, v3}, Lcom/android/server/pm/PackageManagerService;->notifyInstallObserver(Lcom/android/server/pm/PackageInstalledInfo;Landroid/content/pm/IPackageInstallObserver2;)V

    return-void

    :cond_a3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Only a non-staged install of a single APEX is supported"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private installApexPackagesTraced(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;)V"
        }
    .end annotation

    const-wide/32 v0, 0x40000

    :try_start_3
    const-string v2, "installApexPackages"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/android/server/pm/InstallPackageHelper;->installApexPackages(Ljava/util/List;)V
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_10

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    nop

    return-void

    :catchall_10
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    throw v2
.end method

.method private installPackageFromSystemLIF(Ljava/lang/String;[I[IZ)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->getDefParseFlags()I

    move-result v1

    or-int/lit8 v1, v1, 0x1

    or-int/lit8 v1, v1, 0x10

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2, v0}, Lcom/android/server/pm/PackageManagerService;->getSystemPackageScanFlags(Ljava/io/File;)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/server/pm/InstallPackageHelper;->scanSystemPackageTracedLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v10

    :try_start_26
    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    const/4 v7, 0x0

    const/4 v8, 0x0

    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-static {v5}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v9

    move-object v5, v3

    move-object v6, v10

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/pm/SharedLibrariesImpl;->updateSharedLibrariesLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Ljava/util/Map;)V
    :try_end_37
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_26 .. :try_end_37} :catch_38

    goto :goto_56

    :catch_38
    move-exception v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "updateAllSharedLibrariesLPw failed: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v4}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_56
    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v4, v3}, Lcom/android/server/pm/AppDataHelper;->prepareAppDataAfterInstallLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    invoke-direct {p0, v3, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->setPackageInstalledForSystemPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;[I[IZ)V

    return-void
.end method

.method private installPackagesLI(Ljava/util/List;)V
    .registers 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v9, p0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v10, v0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v11, v0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v12, v0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v13, v0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v14, v0

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v15, v0

    const/16 v16, 0x0

    const/4 v6, 0x1

    const-wide/32 v3, 0x40000

    :try_start_44
    const-string v0, "installPackagesLI"

    invoke-static {v3, v4, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1
    :try_end_51
    .catchall {:try_start_44 .. :try_end_51} :catchall_706

    if-eqz v1, :cond_4e4

    :try_start_53
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/InstallRequest;
    :try_end_59
    .catchall {:try_start_53 .. :try_end_59} :catchall_4da

    move-object v2, v1

    :try_start_5a
    const-string/jumbo v1, "preparePackage"

    invoke-static {v3, v4, v1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v5, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    invoke-direct {v9, v1, v5}, Lcom/android/server/pm/InstallPackageHelper;->preparePackageLI(Lcom/android/server/pm/InstallArgs;Lcom/android/server/pm/PackageInstalledInfo;)Lcom/android/server/pm/PrepareResult;

    move-result-object v1
    :try_end_68
    .catch Lcom/android/server/pm/PrepareFailure; {:try_start_5a .. :try_end_68} :catch_3ef
    .catchall {:try_start_5a .. :try_end_68} :catchall_3e1

    move-object v5, v1

    :try_start_69
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    nop

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    invoke-virtual {v1, v6}, Lcom/android/server/pm/PackageInstalledInfo;->setReturnCode(I)V

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;
    :try_end_74
    .catchall {:try_start_69 .. :try_end_74} :catchall_706

    :try_start_74
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v3, v3, Lcom/android/server/pm/InstallArgs;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget-object v3, v3, Lcom/android/server/pm/InstallSource;->installerPackageName:Ljava/lang/String;

    iput-object v3, v1, Lcom/android/server/pm/PackageInstalledInfo;->mInstallerPackageName:Ljava/lang/String;

    iget-object v1, v5, Lcom/android/server/pm/PrepareResult;->mPackageToScan:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    move-object v4, v1

    const-string v1, "com.google.android.exoplayer.gts"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_89
    .catchall {:try_start_74 .. :try_end_89} :catchall_3d4

    if-eqz v1, :cond_ae

    :try_start_8b
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x1110177

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_ae

    const-string v1, "ExoplayerGts"

    const-string/jumbo v3, "setPerfLock();"

    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/InstallPackageHelper;->setPerfLock()V
    :try_end_a3
    .catchall {:try_start_8b .. :try_end_a3} :catchall_a4

    goto :goto_ae

    :catchall_a4
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v11, 0x0

    goto/16 :goto_70e

    :cond_ae
    :goto_ae
    :try_start_ae
    invoke-interface {v13, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    invoke-interface {v12, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    invoke-interface {v11, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_bb
    .catchall {:try_start_ae .. :try_end_bb} :catchall_3d4

    :try_start_bb
    iget-object v3, v5, Lcom/android/server/pm/PrepareResult;->mPackageToScan:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    iget v1, v5, Lcom/android/server/pm/PrepareResult;->mParseFlags:I

    iget v6, v5, Lcom/android/server/pm/PrepareResult;->mScanFlags:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v21

    iget-object v7, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v7, v7, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    iget-object v8, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v8, v8, Lcom/android/server/pm/InstallArgs;->mAbiOverride:Ljava/lang/String;
    :try_end_cd
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_bb .. :try_end_cd} :catch_2ff
    .catchall {:try_start_bb .. :try_end_cd} :catchall_3d4

    move/from16 v23, v1

    move-object/from16 v1, p0

    move-object/from16 v24, v13

    move-object v13, v2

    move-object v2, v3

    const-wide/32 v25, 0x40000

    move/from16 v3, v23

    move-object/from16 v18, v12

    move-object v12, v4

    move v4, v6

    move-object/from16 v17, v5

    move-object/from16 v20, v11

    const/4 v11, 0x1

    const/16 v19, 0x0

    move-wide/from16 v5, v21

    const/4 v11, 0x2

    :try_start_e8
    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/InstallPackageHelper;->scanPackageTracedLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IIJLandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanResult;

    move-result-object v1

    iget-object v2, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v10, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1eb

    iget-object v0, v13, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    const/4 v2, -0x5

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Duplicate package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v4}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " in multi-package install request."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/android/server/pm/PackageInstalledInfo;->setError(ILjava/lang/String;)V
    :try_end_125
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_e8 .. :try_end_125} :catch_2fb
    .catchall {:try_start_e8 .. :try_end_125} :catchall_2f6

    if-eqz v16, :cond_187

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_186

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    if-eq v4, v11, :cond_13e

    goto :goto_12b

    :cond_13e
    iget-object v4, v3, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v4

    const/4 v8, 0x4

    if-eq v4, v8, :cond_148

    goto :goto_12b

    :cond_148
    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v6, v6, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    iget-object v7, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v8, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v11, v8, 0x1

    iput v11, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v27, v8

    nop

    invoke-static {v4, v5}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v29, 0x1

    iget v8, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v3}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v32

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v28, v6

    move-object/from16 v30, v7

    move/from16 v31, v8

    move-object/from16 v33, v11

    invoke-static/range {v27 .. v33}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    const/4 v11, 0x2

    goto :goto_12b

    :cond_186
    goto :goto_1e7

    :cond_187
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/ScanResult;

    iget-object v3, v2, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v3, v3, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static/range {v19 .. v19}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1b6

    invoke-direct {v9, v2}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_1b6
    goto :goto_18f

    :cond_1b7
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1bb
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v3, :cond_1d4

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_1d4
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1e2

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    move/from16 v11, v19

    iput v11, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    goto :goto_1e4

    :cond_1e2
    move/from16 v11, v19

    :goto_1e4
    move/from16 v19, v11

    goto :goto_1bb

    :cond_1e7
    :goto_1e7
    invoke-static/range {v25 .. v26}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :cond_1eb
    move/from16 v11, v19

    :try_start_1ed
    iget-object v2, v1, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v2, v2, Lcom/android/server/pm/ScanRequest;->mOldPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v3, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v3

    invoke-direct {v9, v2, v3}, Lcom/android/server/pm/InstallPackageHelper;->checkNoAppStorageIsConsistent(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v2

    if-nez v2, :cond_2c4

    iget-object v0, v13, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    const/4 v2, -0x7

    const-string v3, "Update attempted to change value of android.internal.PROPERTY_NO_APP_DATA_STORAGE"

    invoke-virtual {v0, v2, v3}, Lcom/android/server/pm/PackageInstalledInfo;->setError(ILjava/lang/String;)V
    :try_end_205
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_1ed .. :try_end_205} :catch_2f4
    .catchall {:try_start_1ed .. :try_end_205} :catchall_704

    if-eqz v16, :cond_267

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_266

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_21f

    goto :goto_20b

    :cond_21f
    iget-object v4, v3, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_229

    goto :goto_20b

    :cond_229
    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v6, v6, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    iget-object v7, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v8, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v11, v8, 0x1

    iput v11, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v27, v8

    nop

    invoke-static {v4, v5}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v29, 0x1

    iget v8, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v3}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v32

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v28, v6

    move-object/from16 v30, v7

    move/from16 v31, v8

    move-object/from16 v33, v11

    invoke-static/range {v27 .. v33}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_20b

    :cond_266
    goto :goto_2c0

    :cond_267
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_26f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_297

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/ScanResult;

    iget-object v3, v2, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v3, v3, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_296

    invoke-direct {v9, v2}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_296
    goto :goto_26f

    :cond_297
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v3, :cond_2b4

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_2b4
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2bf

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput v11, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    :cond_2bf
    goto :goto_29b

    :cond_2c0
    :goto_2c0
    invoke-static/range {v25 .. v26}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :cond_2c4
    :try_start_2c4
    invoke-direct {v9, v1}, Lcom/android/server/pm/InstallPackageHelper;->optimisticallyRegisterAppId(Lcom/android/server/pm/ScanResult;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v15, v12, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v2

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v4}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/pm/PackageManagerService;->getSettingsVersionForPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v3

    invoke-interface {v14, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2e8
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_2c4 .. :try_end_2e8} :catch_2f4
    .catchall {:try_start_2c4 .. :try_end_2e8} :catchall_704

    nop

    move-object/from16 v12, v18

    move-object/from16 v11, v20

    move-object/from16 v13, v24

    move-wide/from16 v3, v25

    const/4 v6, 0x1

    goto/16 :goto_4d

    :catch_2f4
    move-exception v0

    goto :goto_30e

    :catchall_2f6
    move-exception v0

    move/from16 v11, v19

    goto/16 :goto_70e

    :catch_2fb
    move-exception v0

    move/from16 v11, v19

    goto :goto_30e

    :catch_2ff
    move-exception v0

    move-object/from16 v17, v5

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v11, 0x0

    const-wide/32 v25, 0x40000

    move-object v13, v2

    move-object v12, v4

    :goto_30e
    :try_start_30e
    iget-object v1, v13, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    const-string v2, "Scanning Failed."

    invoke-virtual {v1, v2, v0}, Lcom/android/server/pm/PackageInstalledInfo;->setError(Ljava/lang/String;Lcom/android/server/pm/PackageManagerException;)V
    :try_end_315
    .catchall {:try_start_30e .. :try_end_315} :catchall_704

    if-eqz v16, :cond_377

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_31b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_376

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_32f

    goto :goto_31b

    :cond_32f
    iget-object v4, v3, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_339

    goto :goto_31b

    :cond_339
    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v6, v6, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    iget-object v7, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v8, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v11, v8, 0x1

    iput v11, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v27, v8

    nop

    invoke-static {v4, v5}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v29, 0x1

    iget v8, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v3}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v32

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v28, v6

    move-object/from16 v30, v7

    move/from16 v31, v8

    move-object/from16 v33, v11

    invoke-static/range {v27 .. v33}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_31b

    :cond_376
    goto :goto_3d0

    :cond_377
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/ScanResult;

    iget-object v3, v2, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v3, v3, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3a6

    invoke-direct {v9, v2}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_3a6
    goto :goto_37f

    :cond_3a7
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3ab
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3d0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v3, :cond_3c4

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_3c4
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_3cf

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput v11, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    :cond_3cf
    goto :goto_3ab

    :cond_3d0
    :goto_3d0
    invoke-static/range {v25 .. v26}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :catchall_3d4
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v11, 0x0

    const-wide/32 v25, 0x40000

    goto/16 :goto_70e

    :catchall_3e1
    move-exception v0

    move-wide/from16 v25, v3

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v11, 0x0

    move-object v13, v2

    const/4 v8, 0x4

    goto/16 :goto_4d5

    :catch_3ef
    move-exception v0

    move-wide/from16 v25, v3

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v11, 0x0

    move-object v13, v2

    :try_start_3fa
    iget-object v1, v13, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v2, v0, Lcom/android/server/pm/PrepareFailure;->error:I

    invoke-virtual {v0}, Lcom/android/server/pm/PrepareFailure;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/pm/PackageInstalledInfo;->setError(ILjava/lang/String;)V

    iget-object v1, v13, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v0, Lcom/android/server/pm/PrepareFailure;->mConflictingPackage:Ljava/lang/String;

    iput-object v2, v1, Lcom/android/server/pm/PackageInstalledInfo;->mOrigPackage:Ljava/lang/String;

    iget-object v1, v13, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v0, Lcom/android/server/pm/PrepareFailure;->mConflictingPermission:Ljava/lang/String;

    iput-object v2, v1, Lcom/android/server/pm/PackageInstalledInfo;->mOrigPermission:Ljava/lang/String;
    :try_end_411
    .catchall {:try_start_3fa .. :try_end_411} :catchall_4d3

    :try_start_411
    invoke-static/range {v25 .. v26}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_414
    .catchall {:try_start_411 .. :try_end_414} :catchall_704

    if-eqz v16, :cond_476

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_41a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_475

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_42e

    goto :goto_41a

    :cond_42e
    iget-object v4, v3, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v4

    const/4 v8, 0x4

    if-eq v4, v8, :cond_438

    goto :goto_41a

    :cond_438
    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v5

    iget-object v6, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v6, v6, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v6}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v6

    iget-object v7, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v11, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v12, v11, 0x1

    iput v12, v7, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v27, v11

    nop

    invoke-static {v4, v5}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v29, 0x1

    iget v11, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v3}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v32

    iget-object v12, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v28, v6

    move-object/from16 v30, v7

    move/from16 v31, v11

    move-object/from16 v33, v12

    invoke-static/range {v27 .. v33}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_41a

    :cond_475
    goto :goto_4cf

    :cond_476
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_47e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4a6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/ScanResult;

    iget-object v3, v2, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v3, v3, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_4a5

    invoke-direct {v9, v2}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_4a5
    goto :goto_47e

    :cond_4a6
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4aa
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4cf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v3, :cond_4c3

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_4c3
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_4ce

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput v11, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    :cond_4ce
    goto :goto_4aa

    :cond_4cf
    :goto_4cf
    invoke-static/range {v25 .. v26}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :catchall_4d3
    move-exception v0

    const/4 v8, 0x4

    :goto_4d5
    :try_start_4d5
    invoke-static/range {v25 .. v26}, Landroid/os/Trace;->traceEnd(J)V

    nop

    throw v0

    :catchall_4da
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v8, 0x4

    goto/16 :goto_70d

    :cond_4e4
    move-wide/from16 v25, v3

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    const/4 v8, 0x4

    const/4 v11, 0x0

    new-instance v0, Lcom/android/server/pm/ReconcileRequest;

    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v7

    move-object v2, v0

    move-object v3, v10

    move-object/from16 v4, v20

    move-object/from16 v5, v18

    move-object/from16 v6, v24

    move v1, v8

    move-object v8, v14

    invoke-direct/range {v2 .. v8}, Lcom/android/server/pm/ReconcileRequest;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)V

    move-object v2, v0

    const/4 v3, 0x0

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4
    :try_end_50c
    .catchall {:try_start_4d5 .. :try_end_50c} :catchall_704

    :try_start_50c
    const-string/jumbo v0, "reconcilePackages"
    :try_end_50f
    .catch Lcom/android/server/pm/ReconcileFailure; {:try_start_50c .. :try_end_50f} :catch_615
    .catchall {:try_start_50c .. :try_end_50f} :catchall_612

    move-wide/from16 v5, v25

    :try_start_511
    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    iget-object v7, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v7}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v7

    iget-object v8, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-static {v2, v0, v7, v8}, Lcom/android/server/pm/ReconcilePackageUtils;->reconcilePackages(Lcom/android/server/pm/ReconcileRequest;Lcom/android/server/pm/SharedLibrariesImpl;Lcom/android/server/pm/KeySetManagerService;Lcom/android/server/pm/Settings;)Ljava/util/Map;

    move-result-object v0
    :try_end_526
    .catch Lcom/android/server/pm/ReconcileFailure; {:try_start_511 .. :try_end_526} :catch_610
    .catchall {:try_start_511 .. :try_end_526} :catchall_612

    move-object v7, v0

    :try_start_527
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V
    :try_end_52a
    .catchall {:try_start_527 .. :try_end_52a} :catchall_701

    nop

    :try_start_52b
    const-string v0, "commitPackages"

    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    new-instance v0, Lcom/android/server/pm/CommitRequest;

    iget-object v8, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v8}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v8

    invoke-direct {v0, v7, v8}, Lcom/android/server/pm/CommitRequest;-><init>(Ljava/util/Map;[I)V

    move-object v3, v0

    invoke-direct {v9, v3}, Lcom/android/server/pm/InstallPackageHelper;->commitPackagesLocked(Lcom/android/server/pm/CommitRequest;)V
    :try_end_541
    .catchall {:try_start_52b .. :try_end_541} :catchall_60a

    const/16 v16, 0x1

    :try_start_543
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    nop

    monitor-exit v4
    :try_end_548
    .catchall {:try_start_543 .. :try_end_548} :catchall_701

    :try_start_548
    invoke-direct {v9, v3}, Lcom/android/server/pm/InstallPackageHelper;->executePostCommitSteps(Lcom/android/server/pm/CommitRequest;)V
    :try_end_54b
    .catchall {:try_start_548 .. :try_end_54b} :catchall_704

    if-eqz v16, :cond_5ac

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_551
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5ab

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    const/4 v7, 0x2

    if-eq v4, v7, :cond_565

    goto :goto_551

    :cond_565
    iget-object v4, v3, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v4

    if-eq v4, v1, :cond_56e

    goto :goto_551

    :cond_56e
    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v7, v7, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v7

    iget-object v8, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v8, v8, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v8}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v8

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v12, v11, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v13, v12, 0x1

    iput v13, v11, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v25, v12

    nop

    invoke-static {v4, v7}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v27, 0x1

    iget v12, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v3}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v30

    iget-object v13, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v26, v8

    move-object/from16 v28, v11

    move/from16 v29, v12

    move-object/from16 v31, v13

    invoke-static/range {v25 .. v31}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_551

    :cond_5ab
    goto :goto_605

    :cond_5ac
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5b4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5dc

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/ScanResult;

    iget-object v2, v1, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v2, v2, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v15, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_5db

    invoke-direct {v9, v1}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_5db
    goto :goto_5b4

    :cond_5dc
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5e0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_605

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/InstallRequest;

    iget-object v2, v1, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v2, :cond_5f9

    iget-object v2, v1, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_5f9
    iget-object v2, v1, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v2, v2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_604

    iget-object v2, v1, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput v11, v2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    :cond_604
    goto :goto_5e0

    :cond_605
    :goto_605
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    nop

    return-void

    :catchall_60a
    move-exception v0

    :try_start_60b
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    nop

    throw v0
    :try_end_610
    .catchall {:try_start_60b .. :try_end_610} :catchall_701

    :catch_610
    move-exception v0

    goto :goto_618

    :catchall_612
    move-exception v0

    goto/16 :goto_6f9

    :catch_615
    move-exception v0

    move-wide/from16 v5, v25

    :goto_618
    :try_start_618
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_61c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_630

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/InstallRequest;

    iget-object v12, v8, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    const-string v13, "Reconciliation failed..."

    invoke-virtual {v12, v13, v0}, Lcom/android/server/pm/PackageInstalledInfo;->setError(Ljava/lang/String;Lcom/android/server/pm/PackageManagerException;)V
    :try_end_62f
    .catchall {:try_start_618 .. :try_end_62f} :catchall_612

    goto :goto_61c

    :cond_630
    :try_start_630
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v4
    :try_end_634
    .catchall {:try_start_630 .. :try_end_634} :catchall_701

    if-eqz v16, :cond_699

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_63a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_698

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/pm/InstallRequest;

    iget-object v8, v7, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v11, v8, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    const/4 v12, 0x2

    if-eq v11, v12, :cond_64e

    goto :goto_63a

    :cond_64e
    iget-object v11, v8, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v11}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v11

    if-eq v11, v1, :cond_657

    goto :goto_63a

    :cond_657
    iget-object v11, v7, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v11, v11, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v11}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v7, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v12, v12, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v12}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v12

    iget-object v13, v8, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v13, v13, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v13}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v13

    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v5, v1, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v6, v5, 0x1

    iput v6, v1, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v25, v5

    nop

    invoke-static {v11, v12}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v27, 0x1

    iget v5, v8, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v8}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v30

    iget-object v6, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v26, v13

    move-object/from16 v28, v1

    move/from16 v29, v5

    move-object/from16 v31, v6

    invoke-static/range {v25 .. v31}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    const/4 v1, 0x4

    const-wide/32 v5, 0x40000

    goto :goto_63a

    :cond_698
    goto :goto_6f2

    :cond_699
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6a1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6c9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/ScanResult;

    iget-object v5, v4, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v5, v5, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v15, v5, v6}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_6c8

    invoke-direct {v9, v4}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_6c8
    goto :goto_6a1

    :cond_6c9
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6cd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6f2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/InstallRequest;

    iget-object v5, v4, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v5, :cond_6e6

    iget-object v5, v4, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_6e6
    iget-object v5, v4, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_6f1

    iget-object v5, v4, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput v11, v5, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    :cond_6f1
    goto :goto_6cd

    :cond_6f2
    :goto_6f2
    const-wide/32 v4, 0x40000

    invoke-static {v4, v5}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :goto_6f9
    const-wide/32 v5, 0x40000

    :try_start_6fc
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    nop

    throw v0

    :catchall_701
    move-exception v0

    monitor-exit v4
    :try_end_703
    .catchall {:try_start_6fc .. :try_end_703} :catchall_701

    :try_start_703
    throw v0
    :try_end_704
    .catchall {:try_start_703 .. :try_end_704} :catchall_704

    :catchall_704
    move-exception v0

    goto :goto_70e

    :catchall_706
    move-exception v0

    move-object/from16 v20, v11

    move-object/from16 v18, v12

    move-object/from16 v24, v13

    :goto_70d
    const/4 v11, 0x0

    :goto_70e
    if-eqz v16, :cond_770

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_714
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_76f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_728

    goto :goto_714

    :cond_728
    iget-object v4, v3, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v4}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v4

    const/4 v6, 0x4

    if-eq v4, v6, :cond_732

    goto :goto_714

    :cond_732
    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v4, v4, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    iget-object v7, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v7, v7, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v7

    iget-object v8, v3, Lcom/android/server/pm/InstallArgs;->mOriginInfo:Lcom/android/server/pm/OriginInfo;

    iget-object v8, v8, Lcom/android/server/pm/OriginInfo;->mResolvedFile:Ljava/io/File;

    invoke-static {v8}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v8

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v12, v11, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    add-int/lit8 v13, v12, 0x1

    iput v13, v11, Lcom/android/server/pm/PackageManagerService;->mPendingVerificationToken:I

    move/from16 v25, v12

    nop

    invoke-static {v4, v7}, Lcom/android/server/pm/PackageManagerServiceUtils;->buildVerificationRootHashString(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v27, 0x1

    iget v12, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    invoke-virtual {v3}, Lcom/android/server/pm/InstallArgs;->getUser()Landroid/os/UserHandle;

    move-result-object v30

    iget-object v13, v9, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    move-object/from16 v26, v8

    move-object/from16 v28, v11

    move/from16 v29, v12

    move-object/from16 v31, v13

    invoke-static/range {v25 .. v31}, Lcom/android/server/pm/VerificationUtils;->broadcastPackageVerified(ILandroid/net/Uri;ILjava/lang/String;ILandroid/os/UserHandle;Landroid/content/Context;)V

    goto :goto_714

    :cond_76f
    goto :goto_7c9

    :cond_770
    invoke-interface {v10}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_778
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7a0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/ScanResult;

    iget-object v3, v2, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v3, v3, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v15, v3, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_79f

    invoke-direct {v9, v2}, Lcom/android/server/pm/InstallPackageHelper;->cleanUpAppIdCreation(Lcom/android/server/pm/ScanResult;)V

    :cond_79f
    goto :goto_778

    :cond_7a0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7a4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7c9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v3, :cond_7bd

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_7bd
    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v3, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_7c8

    iget-object v3, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iput v11, v3, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    :cond_7c8
    goto :goto_7a4

    :cond_7c9
    :goto_7c9
    const-wide/32 v1, 0x40000

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    throw v0
.end method

.method private installPackagesTracedLI(Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;)V"
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    const-wide/32 v2, 0x40000

    :try_start_5
    const-string v4, "installPackages"

    invoke-static {v2, v3, v4}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-boolean v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    if-nez v4, :cond_1f

    invoke-static {}, Landroid/perf/PerfStub;->getInstance()Landroid/perf/PerfStub;

    move-result-object v4

    const/4 v5, 0x0

    const v6, 0x7fffffff

    const/4 v7, -0x1

    invoke-interface {v4, v5, v6, v7}, Landroid/perf/PerfStub;->perfPackageInstallBoost(Ljava/lang/String;II)I

    move-result v4

    move v0, v4

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    :cond_1f
    invoke-direct {p0, p1}, Lcom/android/server/pm/InstallPackageHelper;->installPackagesLI(Ljava/util/List;)V
    :try_end_22
    .catchall {:try_start_5 .. :try_end_22} :catchall_34

    iget-boolean v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    if-eqz v4, :cond_2f

    invoke-static {}, Landroid/perf/PerfStub;->getInstance()Landroid/perf/PerfStub;

    move-result-object v4

    invoke-interface {v4, v0}, Landroid/perf/PerfStub;->perfLockReleaseHandler(I)I

    iput-boolean v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    :cond_2f
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    nop

    return-void

    :catchall_34
    move-exception v4

    iget-boolean v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    if-eqz v5, :cond_42

    invoke-static {}, Landroid/perf/PerfStub;->getInstance()Landroid/perf/PerfStub;

    move-result-object v5

    invoke-interface {v5, v0}, Landroid/perf/PerfStub;->perfLockReleaseHandler(I)I

    iput-boolean v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mIsPerfLockAcquired:Z

    :cond_42
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    throw v4
.end method

.method private installStubPackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_COMPRESSION:Z

    if-eqz v0, :cond_20

    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Uncompressing system stub; pkg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_20
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/server/pm/InstallPackageHelper;->decompressPackage(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_74

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v1

    :try_start_33
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Lcom/android/server/pm/Settings;->disableSystemPackageLPw(Ljava/lang/String;Z)Z

    monitor-exit v1
    :try_end_40
    .catchall {:try_start_33 .. :try_end_40} :catchall_71

    new-instance v1, Lcom/android/server/pm/RemovePackageHelper;

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v1, v2}, Lcom/android/server/pm/RemovePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    invoke-virtual {v1, p1, v4}, Lcom/android/server/pm/RemovePackageHelper;->removePackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Z)V

    const/4 v2, 0x0

    :try_start_4b
    invoke-virtual {p0, v0, p2, p3, v2}, Lcom/android/server/pm/InstallPackageHelper;->scanSystemPackageTracedLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v2
    :try_end_4f
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_4b .. :try_end_4f} :catch_50

    return-object v2

    :catch_50
    move-exception v2

    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to install compressed system package:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {v1, v0}, Lcom/android/server/pm/RemovePackageHelper;->removeCodePathLI(Ljava/io/File;)V

    throw v2

    :catchall_71
    move-exception v2

    :try_start_72
    monitor-exit v1
    :try_end_73
    .catchall {:try_start_72 .. :try_end_73} :catchall_71

    throw v2

    :cond_74
    new-instance v1, Lcom/android/server/pm/PackageManagerException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to decompress stub at "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/server/pm/PackageManagerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private maybeClearProfilesForUpgradesLI(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    .registers 7

    if-eqz p1, :cond_54

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_54

    :cond_b
    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v0

    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_18

    return-void

    :cond_18
    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/AppDataHelper;->clearAppProfilesLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_53

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " clear profile due to version change "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " != "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_53
    return-void

    :cond_54
    :goto_54
    return-void
.end method

.method private notifyPackageChangeObserversOnUpdate(Lcom/android/server/pm/ReconciledPackage;)V
    .registers 9

    iget-object v0, p1, Lcom/android/server/pm/ReconciledPackage;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v1, p1, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v1, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    new-instance v3, Landroid/content/pm/PackageChangeEvent;

    invoke-direct {v3}, Landroid/content/pm/PackageChangeEvent;-><init>()V

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Landroid/content/pm/PackageChangeEvent;->packageName:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v4

    iput-wide v4, v3, Landroid/content/pm/PackageChangeEvent;->version:J

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getLastUpdateTime()J

    move-result-wide v4

    iput-wide v4, v3, Landroid/content/pm/PackageChangeEvent;->lastUpdateTimeMillis:J

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_2c

    iget-boolean v6, v2, Lcom/android/server/pm/PackageRemovedInfo;->mIsUpdate:Z

    if-nez v6, :cond_2a

    goto :goto_2c

    :cond_2a
    move v6, v5

    goto :goto_2d

    :cond_2c
    :goto_2c
    move v6, v4

    :goto_2d
    iput-boolean v6, v3, Landroid/content/pm/PackageChangeEvent;->newInstalled:Z

    if-eqz v2, :cond_36

    iget-boolean v6, v2, Lcom/android/server/pm/PackageRemovedInfo;->mDataRemoved:Z

    if-eqz v6, :cond_36

    goto :goto_37

    :cond_36
    move v4, v5

    :goto_37
    iput-boolean v4, v3, Landroid/content/pm/PackageChangeEvent;->dataRemoved:Z

    iput-boolean v5, v3, Landroid/content/pm/PackageChangeEvent;->isDeleted:Z

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v4, v3}, Lcom/android/server/pm/PackageManagerService;->notifyPackageChangeObservers(Landroid/content/pm/PackageChangeEvent;)V

    return-void
.end method

.method private static onRestoreComplete(ILandroid/content/Context;Landroid/content/IntentSender;)V
    .registers 13

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    nop

    invoke-static {p0}, Landroid/content/pm/PackageManager;->installStatusToPublicStatus(I)I

    move-result v1

    const-string v2, "android.content.pm.extra.STATUS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :try_start_f
    invoke-static {}, Landroid/app/BroadcastOptions;->makeBasic()Landroid/app/BroadcastOptions;

    move-result-object v1

    move-object v9, v1

    const/4 v1, 0x0

    invoke-virtual {v9, v1}, Landroid/app/BroadcastOptions;->setPendingIntentBackgroundActivityLaunchAllowed(Z)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {v9}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v8

    move-object v1, p2

    move-object v2, p1

    move-object v4, v0

    invoke-virtual/range {v1 .. v8}, Landroid/content/IntentSender;->sendIntent(Landroid/content/Context;ILandroid/content/Intent;Landroid/content/IntentSender$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_26
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_f .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception v1

    :goto_28
    return-void
.end method

.method private optimisticallyRegisterAppId(Lcom/android/server/pm/ScanResult;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    iget-boolean v0, p1, Lcom/android/server/pm/ScanResult;->mExistingSettingCopied:Z

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Lcom/android/server/pm/ScanResult;->needsNewAppId()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    return v0

    :cond_d
    :goto_d
    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v0

    :try_start_12
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v2, p1, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {p1}, Lcom/android/server/pm/ScanResult;->needsNewAppId()Z

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/pm/Settings;->registerAppIdLPw(Lcom/android/server/pm/PackageSetting;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_22

    throw v1
.end method

.method private performBackupManagerRestore(IILcom/android/server/pm/PackageInstalledInfo;)Z
    .registers 10

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerServiceInjector;->getIBackupManager()Landroid/app/backup/IBackupManager;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "PackageManager"

    if-eqz v0, :cond_75

    const/4 v3, -0x1

    if-ne p1, v3, :cond_f

    const/4 p1, 0x0

    :cond_f
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v3, :cond_34

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "token "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " to BM for possible restore for user "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_34
    const-wide/32 v3, 0x40000

    const-string/jumbo v5, "restore"

    invoke-static {v3, v4, v5, p2}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    :try_start_3d
    invoke-interface {v0, p1}, Landroid/app/backup/IBackupManager;->isUserReadyForBackup(I)Z

    move-result v3

    if-eqz v3, :cond_4d

    iget-object v3, p3, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, p1, v3, p2}, Landroid/app/backup/IBackupManager;->restoreAtInstallForUser(ILjava/lang/String;I)V

    goto :goto_72

    :cond_4d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "User "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is not ready. Restore at install didn\'t take place."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_69
    .catch Landroid/os/RemoteException; {:try_start_3d .. :try_end_69} :catch_71
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_69} :catch_6a

    return v1

    :catch_6a
    move-exception v3

    const-string v4, "Exception trying to enqueue restore"

    invoke-static {v2, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1

    :catch_71
    move-exception v1

    :goto_72
    nop

    const/4 v1, 0x1

    return v1

    :cond_75
    const-string v3, "Backup Manager not found!"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private performRollbackManagerRestore(IILcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/PostInstallData;)Z
    .registers 28

    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v12

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v13

    const/4 v4, -0x1

    const-wide/16 v5, -0x1

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v7

    :try_start_1c
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v12}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v8
    :try_end_2a
    .catchall {:try_start_1c .. :try_end_2a} :catchall_91

    move v4, v8

    move/from16 v14, p1

    :try_start_2d
    invoke-virtual {v0, v14}, Lcom/android/server/pm/PackageSetting;->getCeDataInode(I)J

    move-result-wide v8
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_96

    move-wide v5, v8

    move v15, v4

    move-wide/from16 v16, v5

    goto :goto_3b

    :cond_36
    move/from16 v14, p1

    move v15, v4

    move-wide/from16 v16, v5

    :goto_3b
    const/4 v11, 0x1

    :try_start_3c
    invoke-virtual {v0, v13, v11}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v4

    move-object/from16 v18, v4

    monitor-exit v7
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_8c

    const/4 v4, 0x0

    if-eqz v3, :cond_5d

    iget-object v5, v3, Lcom/android/server/pm/PostInstallData;->args:Lcom/android/server/pm/InstallArgs;

    if-eqz v5, :cond_5d

    iget-object v5, v3, Lcom/android/server/pm/PostInstallData;->args:Lcom/android/server/pm/InstallArgs;

    iget v5, v5, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    const/high16 v6, 0x40000

    and-int/2addr v5, v6

    if-nez v5, :cond_5b

    iget-object v5, v3, Lcom/android/server/pm/PostInstallData;->args:Lcom/android/server/pm/InstallArgs;

    iget v5, v5, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_5d

    :cond_5b
    move v5, v11

    goto :goto_5e

    :cond_5d
    move v5, v4

    :goto_5e
    move/from16 v19, v5

    if-eqz v0, :cond_8b

    if-eqz v19, :cond_8b

    iget-object v4, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-static {v4, v0}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getSeInfo(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/pkg/PackageStateInternal;)Ljava/lang/String;

    move-result-object v20

    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v5, Lcom/android/server/rollback/RollbackManagerInternal;

    invoke-virtual {v4, v5}, Lcom/android/server/pm/PackageManagerServiceInjector;->getLocalService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v21, v4

    check-cast v21, Lcom/android/server/rollback/RollbackManagerInternal;

    nop

    invoke-static/range {v18 .. v18}, Landroid/os/UserHandle;->toUserHandles([I)Ljava/util/List;

    move-result-object v6

    move-object/from16 v4, v21

    move-object v5, v12

    move v7, v15

    move-wide/from16 v8, v16

    move-object/from16 v10, v20

    move/from16 v22, v11

    move/from16 v11, p2

    invoke-interface/range {v4 .. v11}, Lcom/android/server/rollback/RollbackManagerInternal;->snapshotAndRestoreUserData(Ljava/lang/String;Ljava/util/List;IJLjava/lang/String;I)V

    return v22

    :cond_8b
    return v4

    :catchall_8c
    move-exception v0

    move v4, v15

    move-wide/from16 v5, v16

    goto :goto_94

    :catchall_91
    move-exception v0

    move/from16 v14, p1

    :goto_94
    :try_start_94
    monitor-exit v7
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_96

    throw v0

    :catchall_96
    move-exception v0

    goto :goto_94
.end method

.method private prepareInitialScanRequest(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanRequest;
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v15, p1

    const/4 v2, 0x0

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v3

    :try_start_a
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getPlatformPackage()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-static/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRealPackageOrNull(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/pm/Settings;->getRenamedPackageLPr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v15, v4}, Lcom/android/server/pm/ScanPackageUtils;->getRealPackageName(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v16, v5

    if-eqz v16, :cond_27

    invoke-static {v15, v4}, Lcom/android/server/pm/ScanPackageUtils;->ensurePackageRenamed(Lcom/android/server/pm/parsing/pkg/ParsedPackage;Ljava/lang/String;)V

    :cond_27
    invoke-direct {v1, v15, v4}, Lcom/android/server/pm/InstallPackageHelper;->getOriginalPackageLocked(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v9

    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    move-object v14, v5

    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mTransferredPackages:Landroid/util/ArraySet;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_68

    const-string v5, "PackageManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " was transferred to another, but its .apk remains"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_68
    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v8

    const/4 v5, 0x0

    if-eqz v14, :cond_7d

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->hasSharedUser()Z

    move-result v6

    if-nez v6, :cond_82

    :cond_7d
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isLeavingSharedUid()Z

    move-result v6

    move v5, v6

    :cond_82
    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_9a

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_9a

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11, v7, v7, v6}, Lcom/android/server/pm/Settings;->getSharedUserLPw(Ljava/lang/String;IIZ)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v10

    move-object v12, v10

    goto :goto_9c

    :cond_9a
    const/4 v10, 0x0

    move-object v12, v10

    :goto_9c
    sget-boolean v10, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v10, :cond_de

    const/high16 v10, -0x80000000

    and-int v10, p2, v10

    if-eqz v10, :cond_de

    if-eqz v12, :cond_de

    const-string v10, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Shared UserID "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, " (uid="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget v13, v12, Lcom/android/server/pm/SharedUserSetting;->mAppId:I

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "): packages="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v12}, Lcom/android/server/pm/SharedUserSetting;->getPackageStates()Landroid/util/ArraySet;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_de
    if-eqz v14, :cond_ec

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10, v14}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v10
    :try_end_e8
    .catchall {:try_start_a .. :try_end_e8} :catchall_12b

    move-object v2, v10

    move-object/from16 v17, v2

    goto :goto_ee

    :cond_ec
    move-object/from16 v17, v2

    :goto_ee
    :try_start_ee
    monitor-exit v3
    :try_end_ef
    .catchall {:try_start_ee .. :try_end_ef} :catchall_127

    if-eqz v0, :cond_101

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_101

    move v13, v6

    goto :goto_102

    :cond_101
    move v13, v7

    :goto_102
    new-instance v18, Lcom/android/server/pm/ScanRequest;

    if-nez v14, :cond_108

    const/4 v2, 0x0

    goto :goto_10c

    :cond_108
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v2

    :goto_10c
    move-object v5, v2

    move-object/from16 v2, v18

    move-object/from16 v3, p1

    move-object/from16 v4, v17

    move-object v6, v14

    move-object v7, v12

    move-object/from16 v10, v16

    move/from16 v11, p2

    move-object/from16 v19, v12

    move/from16 v12, p3

    move-object/from16 v20, v14

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    invoke-direct/range {v2 .. v15}, Lcom/android/server/pm/ScanRequest;-><init>(Lcom/android/server/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Ljava/lang/String;IIZLandroid/os/UserHandle;Ljava/lang/String;)V

    return-object v18

    :catchall_127
    move-exception v0

    move-object/from16 v2, v17

    goto :goto_12c

    :catchall_12b
    move-exception v0

    :goto_12c
    :try_start_12c
    monitor-exit v3
    :try_end_12d
    .catchall {:try_start_12c .. :try_end_12d} :catchall_12b

    throw v0
.end method

.method private preparePackageLI(Lcom/android/server/pm/InstallArgs;Lcom/android/server/pm/PackageInstalledInfo;)Lcom/android/server/pm/PrepareResult;
    .registers 46
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PrepareFailure;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iget v4, v2, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    new-instance v5, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/pm/InstallArgs;->getCodePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v6, v2, Lcom/android/server/pm/InstallArgs;->mVolumeUuid:Ljava/lang/String;

    if-eqz v6, :cond_17

    const/4 v6, 0x1

    goto :goto_18

    :cond_17
    const/4 v6, 0x0

    :goto_18
    and-int/lit16 v9, v4, 0x800

    if-eqz v9, :cond_1e

    const/4 v9, 0x1

    goto :goto_1f

    :cond_1e
    const/4 v9, 0x0

    :goto_1f
    and-int/lit16 v10, v4, 0x4000

    if-eqz v10, :cond_25

    const/4 v10, 0x1

    goto :goto_26

    :cond_25
    const/4 v10, 0x0

    :goto_26
    const/high16 v11, 0x10000

    and-int v12, v4, v11

    if-eqz v12, :cond_2e

    const/4 v12, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v12, 0x0

    :goto_2f
    iget v13, v2, Lcom/android/server/pm/InstallArgs;->mInstallReason:I

    const/4 v14, 0x5

    if-ne v13, v14, :cond_36

    const/4 v13, 0x1

    goto :goto_37

    :cond_36
    const/4 v13, 0x0

    :goto_37
    const/4 v14, 0x6

    iget-object v15, v2, Lcom/android/server/pm/InstallArgs;->mMoveInfo:Lcom/android/server/pm/MoveInfo;

    if-eqz v15, :cond_3e

    or-int/lit16 v14, v14, 0x200

    :cond_3e
    and-int/lit16 v15, v4, 0x1000

    if-eqz v15, :cond_44

    or-int/lit16 v14, v14, 0x400

    :cond_44
    if-eqz v9, :cond_48

    or-int/lit16 v14, v14, 0x2000

    :cond_48
    if-eqz v10, :cond_4c

    or-int/lit16 v14, v14, 0x4000

    :cond_4c
    if-eqz v12, :cond_54

    const v15, 0x8000

    or-int/2addr v14, v15

    move v15, v14

    goto :goto_55

    :cond_54
    move v15, v14

    :goto_55
    sget-boolean v14, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v14, :cond_71

    const-string v14, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "installPackageLI: path="

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_71
    const/16 v7, -0x74

    if-eqz v9, :cond_96

    if-nez v6, :cond_78

    goto :goto_96

    :cond_78
    const-string v8, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Incompatible ephemeral install; external="

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v8, Lcom/android/server/pm/PrepareFailure;

    invoke-direct {v8, v7}, Lcom/android/server/pm/PrepareFailure;-><init>(I)V

    throw v8

    :cond_96
    :goto_96
    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v11}, Lcom/android/server/pm/PackageManagerService;->getDefParseFlags()I

    move-result v11

    const/high16 v14, -0x80000000

    or-int/2addr v11, v14

    or-int/lit8 v11, v11, 0x40

    if-eqz v6, :cond_a6

    const/16 v16, 0x8

    goto :goto_a8

    :cond_a6
    const/16 v16, 0x0

    :goto_a8
    or-int v11, v11, v16

    const-string/jumbo v14, "parsePackage"

    const-wide/32 v7, 0x40000

    invoke-static {v7, v8, v14}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    :try_start_b3
    iget-object v14, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v14, v14, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v14}, Lcom/android/server/pm/PackageManagerServiceInjector;->getPreparingPackageParser()Lcom/android/server/pm/parsing/PackageParser2;

    move-result-object v14
    :try_end_bb
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_b3 .. :try_end_bb} :catch_12f7
    .catchall {:try_start_b3 .. :try_end_bb} :catchall_12e2

    const/4 v7, 0x0

    :try_start_bc
    invoke-virtual {v14, v5, v11, v7}, Lcom/android/server/pm/parsing/PackageParser2;->parsePackage(Ljava/io/File;IZ)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    move-result-object v8

    move-object v7, v8

    invoke-static {v7}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->validatePackageDexMetadata(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    :try_end_c4
    .catchall {:try_start_bc .. :try_end_c4} :catchall_12bf

    if-eqz v14, :cond_f6

    :try_start_c6
    invoke-virtual {v14}, Lcom/android/server/pm/parsing/PackageParser2;->close()V
    :try_end_c9
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_c6 .. :try_end_c9} :catch_e0
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_ca

    goto :goto_f6

    :catchall_ca
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    move-object/from16 v33, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v34, v10

    move/from16 v36, v11

    move/from16 v35, v12

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1315

    :catch_e0
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    move-object/from16 v33, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v34, v10

    move/from16 v36, v11

    move/from16 v35, v12

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_130b

    :cond_f6
    :goto_f6
    const-wide/32 v17, 0x40000

    invoke-static/range {v17 .. v18}, Landroid/os/Trace;->traceEnd(J)V

    nop

    if-eqz v9, :cond_16c

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion()I

    move-result v8

    const/16 v14, 0x1a

    if-lt v8, v14, :cond_13e

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_110

    move-object/from16 v33, v5

    goto :goto_16e

    :cond_110
    const-string v8, "PackageManager"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v33, v5

    const-string v5, "Instant app package "

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, " may not declare sharedUserId."

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Lcom/android/server/pm/PrepareFailure;

    const-string v8, "Instant app package may not declare a sharedUserId"

    const/16 v14, -0x74

    invoke-direct {v5, v14, v8}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_13e
    move-object/from16 v33, v5

    const-string v5, "PackageManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Instant app package "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, " does not target at least O"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Lcom/android/server/pm/PrepareFailure;

    const-string v8, "Instant app package must target at least O"

    const/16 v14, -0x74

    invoke-direct {v5, v14, v8}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_16c
    move-object/from16 v33, v5

    :goto_16e
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isStaticSharedLibrary()Z

    move-result v5

    const/16 v8, -0x13

    if-eqz v5, :cond_18b

    invoke-static {v7}, Lcom/android/server/pm/PackageManagerService;->renameStaticSharedLibraryPackage(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)V

    if-nez v6, :cond_17c

    goto :goto_18b

    :cond_17c
    const-string v5, "PackageManager"

    const-string v14, "Static shared libs can only be installed on internal storage."

    invoke-static {v5, v14}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Lcom/android/server/pm/PrepareFailure;

    const-string v14, "Packages declaring static-shared libs cannot be updated"

    invoke-direct {v5, v8, v14}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v5

    :cond_18b
    :goto_18b
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v3, Lcom/android/server/pm/PackageInstalledInfo;->mName:Ljava/lang/String;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isTestOnly()Z

    move-result v14

    if-eqz v14, :cond_1aa

    and-int/lit8 v14, v4, 0x4

    if-eqz v14, :cond_19e

    move/from16 v34, v10

    goto :goto_1ac

    :cond_19e
    new-instance v8, Lcom/android/server/pm/PrepareFailure;

    const/16 v14, -0xf

    move/from16 v34, v10

    const-string v10, "installPackageLI"

    invoke-direct {v8, v14, v10}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v8

    :cond_1aa
    move/from16 v34, v10

    :goto_1ac
    iget-object v10, v2, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    sget-object v14, Landroid/content/pm/SigningDetails;->UNKNOWN:Landroid/content/pm/SigningDetails;

    if-eq v10, v14, :cond_1b8

    iget-object v10, v2, Lcom/android/server/pm/InstallArgs;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-interface {v7, v10}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    goto :goto_1d0

    :cond_1b8
    invoke-static {}, Landroid/content/pm/parsing/result/ParseTypeImpl;->forDefaultParsing()Landroid/content/pm/parsing/result/ParseTypeImpl;

    move-result-object v10

    const/4 v14, 0x0

    invoke-static {v10, v7, v14}, Lcom/android/server/pm/pkg/parsing/ParsingPackageUtils;->getSigningDetails(Landroid/content/pm/parsing/result/ParseInput;Lcom/android/server/pm/pkg/parsing/ParsingPackageRead;Z)Landroid/content/pm/parsing/result/ParseResult;

    move-result-object v17

    invoke-interface/range {v17 .. v17}, Landroid/content/pm/parsing/result/ParseResult;->isError()Z

    move-result v14

    if-nez v14, :cond_12ae

    invoke-interface/range {v17 .. v17}, Landroid/content/pm/parsing/result/ParseResult;->getResult()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/pm/SigningDetails;

    invoke-interface {v7, v14}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    :goto_1d0
    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceStub;->get()Lcom/android/server/pm/PackageManagerServiceStub;

    move-result-object v10

    invoke-virtual {v10, v7}, Lcom/android/server/pm/PackageManagerServiceStub;->checkEnterpriseRestriction(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)Z

    move-result v10

    if-nez v10, :cond_1286

    const/4 v10, 0x2

    if-eqz v9, :cond_214

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/pm/SigningDetails;->getSignatureSchemeVersion()I

    move-result v14

    if-lt v14, v10, :cond_1e8

    goto :goto_214

    :cond_1e8
    const-string v8, "PackageManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Instant app package "

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, " is not signed with at least APK Signature Scheme v2"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v8, Lcom/android/server/pm/PrepareFailure;

    const-string v10, "Instant app package must be signed with APK Signature Scheme v2 or greater"

    const/16 v14, -0x74

    invoke-direct {v8, v14, v10}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v8

    :cond_214
    :goto_214
    const/16 v24, 0x0

    const/4 v14, 0x0

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v8

    and-int/lit8 v17, v4, 0x2

    const/high16 v26, 0x200000

    if-eqz v17, :cond_43d

    :try_start_222
    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10, v5}, Lcom/android/server/pm/Settings;->getRenamedPackageLPr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_22a
    .catchall {:try_start_222 .. :try_end_22a} :catchall_42b

    move/from16 v35, v12

    :try_start_22c
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getOriginalPackages()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2b5

    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v12, v12, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v12, v10}, Lcom/android/server/utils/WatchedArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2b2

    invoke-interface {v7, v10}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setPackageName(Ljava/lang/String;)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v12
    :try_end_247
    .catchall {:try_start_22c .. :try_end_247} :catchall_41b

    move-object v5, v12

    const/4 v14, 0x1

    :try_start_249
    sget-boolean v12, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v12, :cond_296

    const-string v12, "PackageManager"
    :try_end_24f
    .catchall {:try_start_249 .. :try_end_24f} :catchall_2a0

    move/from16 v17, v14

    :try_start_251
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_256
    .catchall {:try_start_251 .. :try_end_256} :catchall_284

    move/from16 v36, v11

    :try_start_258
    const-string v11, "Replacing existing renamed package: oldName="

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " pkgName="

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_273
    .catchall {:try_start_258 .. :try_end_273} :catchall_274

    goto :goto_29a

    :catchall_274
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move/from16 v14, v17

    move-object v13, v3

    goto/16 :goto_1281

    :catchall_284
    move-exception v0

    move/from16 v36, v11

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move/from16 v14, v17

    move-object v13, v3

    goto/16 :goto_1281

    :cond_296
    move/from16 v36, v11

    move/from16 v17, v14

    :goto_29a
    move/from16 v14, v17

    move-object/from16 v17, v10

    goto/16 :goto_343

    :catchall_2a0
    move-exception v0

    move/from16 v36, v11

    move/from16 v17, v14

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1281

    :cond_2b2
    move/from16 v36, v11

    goto :goto_2b7

    :cond_2b5
    move/from16 v36, v11

    :goto_2b7
    :try_start_2b7
    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v11, v5}, Lcom/android/server/utils/WatchedArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v11
    :try_end_2bf
    .catchall {:try_start_2b7 .. :try_end_2bf} :catchall_40d

    if-eqz v11, :cond_341

    const/4 v14, 0x1

    :try_start_2c2
    invoke-static {}, Landroid/perf/PerfStub;->getInstance()Landroid/perf/PerfStub;

    move-result-object v11

    move-object/from16 v17, v10

    const/4 v10, 0x0

    const/4 v12, -0x1

    invoke-interface {v11, v5, v12, v10}, Landroid/perf/PerfStub;->perfAppUpdateBoost(Ljava/lang/String;II)I

    sget-boolean v10, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_2cf
    .catchall {:try_start_2c2 .. :try_end_2cf} :catchall_331

    if-eqz v10, :cond_2e9

    :try_start_2d1
    const-string v10, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Replace existing package: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e9
    .catchall {:try_start_2d1 .. :try_end_2e9} :catchall_40d

    :cond_2e9
    if-eqz v5, :cond_32c

    :try_start_2eb
    new-instance v10, Landroid/util/BoostFramework;

    invoke-direct {v10}, Landroid/util/BoostFramework;-><init>()V

    nop

    iget v11, v10, Landroid/util/BoostFramework;->board_first_api_lvl:I

    const/16 v12, 0x21

    if-ge v11, v12, :cond_305

    iget v11, v10, Landroid/util/BoostFramework;->board_api_lvl:I
    :try_end_2f9
    .catchall {:try_start_2eb .. :try_end_2f9} :catchall_331

    if-ge v11, v12, :cond_305

    move/from16 v16, v14

    const/16 v11, 0x8

    const/4 v12, 0x1

    const/4 v14, 0x0

    :try_start_301
    invoke-virtual {v10, v11, v14, v5, v12}, Landroid/util/BoostFramework;->perfUXEngine_events(IILjava/lang/String;I)I

    goto :goto_309

    :cond_305
    move/from16 v16, v14

    const/16 v11, 0x8

    :goto_309
    const/16 v12, 0x1092

    const/4 v14, 0x2

    new-array v11, v14, [I

    const/16 v18, 0x0

    aput v18, v11, v18

    const/16 v18, -0x1

    const/16 v19, 0x1

    aput v18, v11, v19

    invoke-virtual {v10, v12, v5, v14, v11}, Landroid/util/BoostFramework;->perfEvent(ILjava/lang/String;I[I)V
    :try_end_31b
    .catchall {:try_start_301 .. :try_end_31b} :catchall_31c

    goto :goto_32e

    :catchall_31c
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move/from16 v14, v16

    move-object v13, v3

    goto/16 :goto_1281

    :cond_32c
    move/from16 v16, v14

    :goto_32e
    move/from16 v14, v16

    goto :goto_343

    :catchall_331
    move-exception v0

    move/from16 v16, v14

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1281

    :cond_341
    move-object/from16 v17, v10

    :goto_343
    if-eqz v14, :cond_404

    :try_start_345
    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v10, v5}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v10}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getTargetSdkVersion()I

    move-result v11

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getTargetSdkVersion()I

    move-result v12
    :try_end_357
    .catchall {:try_start_345 .. :try_end_357} :catchall_3f2

    move-object/from16 v16, v5

    const/16 v5, 0x16

    if-le v11, v5, :cond_3af

    if-le v12, v5, :cond_362

    move/from16 v18, v14

    goto :goto_3b1

    :cond_362
    :try_start_362
    new-instance v5, Lcom/android/server/pm/PrepareFailure;
    :try_end_364
    .catchall {:try_start_362 .. :try_end_364} :catchall_39d

    move/from16 v18, v14

    :try_start_366
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Package "

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, " new target SDK "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, " doesn\'t support runtime permissions but the old target SDK "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, " does."

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v14, -0x1a

    invoke-direct {v5, v14, v2}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v5

    :catchall_39d
    move-exception v0

    move/from16 v18, v14

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object/from16 v5, v16

    move-object v13, v3

    goto/16 :goto_1281

    :cond_3af
    move/from16 v18, v14

    :goto_3b1
    invoke-interface {v10}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isPersistent()Z

    move-result v2

    if-eqz v2, :cond_408

    and-int v2, v4, v26

    if-eqz v2, :cond_3bc

    goto :goto_408

    :cond_3bc
    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Package "

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v10}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, " is a persistent app. Persistent apps are not updateable."

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v14, -0x2

    invoke-direct {v2, v14, v5}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2
    :try_end_3e0
    .catchall {:try_start_366 .. :try_end_3e0} :catchall_3e0

    :catchall_3e0
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object/from16 v5, v16

    move/from16 v14, v18

    move-object v13, v3

    goto/16 :goto_1281

    :catchall_3f2
    move-exception v0

    move-object/from16 v16, v5

    move/from16 v18, v14

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1281

    :cond_404
    move-object/from16 v16, v5

    move/from16 v18, v14

    :cond_408
    :goto_408
    move-object/from16 v5, v16

    move/from16 v2, v18

    goto :goto_442

    :catchall_40d
    move-exception v0

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1281

    :catchall_41b
    move-exception v0

    move/from16 v36, v11

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1281

    :catchall_42b
    move-exception v0

    move/from16 v36, v11

    move/from16 v35, v12

    move-object v2, v0

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    goto/16 :goto_1281

    :cond_43d
    move/from16 v36, v11

    move/from16 v35, v12

    move v2, v14

    :goto_442
    :try_start_442
    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10, v5}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v10
    :try_end_44a
    .catchall {:try_start_442 .. :try_end_44a} :catchall_126f

    move-object v11, v10

    if-nez v11, :cond_493

    :try_start_44d
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isSdkLibrary()Z

    move-result v12

    if-eqz v12, :cond_493

    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSdkLibName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v12, v14}, Lcom/android/server/pm/SharedLibrariesImpl;->getSharedLibraryInfos(Ljava/lang/String;)Lcom/android/server/utils/WatchedLongSparseArray;

    move-result-object v12

    if-eqz v12, :cond_47f

    invoke-virtual {v12}, Lcom/android/server/utils/WatchedLongSparseArray;->size()I

    move-result v14

    if-lez v14, :cond_47f

    const/4 v14, 0x0

    invoke-virtual {v12, v14}, Lcom/android/server/utils/WatchedLongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/content/pm/SharedLibraryInfo;

    move-object/from16 v14, v16

    move-object/from16 v16, v11

    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    move-object/from16 v17, v12

    invoke-virtual {v14}, Landroid/content/pm/SharedLibraryInfo;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v11
    :try_end_47e
    .catchall {:try_start_44d .. :try_end_47e} :catchall_484

    goto :goto_497

    :cond_47f
    move-object/from16 v16, v11

    move-object/from16 v17, v12

    goto :goto_495

    :catchall_484
    move-exception v0

    move v14, v2

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v2, v0

    move-object v13, v3

    goto/16 :goto_1281

    :cond_493
    move-object/from16 v16, v11

    :goto_495
    move-object/from16 v11, v16

    :goto_497
    :try_start_497
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isStaticSharedLibrary()Z

    move-result v12
    :try_end_49b
    .catchall {:try_start_497 .. :try_end_49b} :catchall_126f

    if-eqz v12, :cond_4b7

    :try_start_49d
    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    invoke-virtual {v12, v7}, Lcom/android/server/pm/SharedLibrariesImpl;->getLatestStaticSharedLibraVersionLPr(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Landroid/content/pm/SharedLibraryInfo;

    move-result-object v12

    if-eqz v12, :cond_4b4

    iget-object v14, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v14, v14, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    move-object/from16 v16, v11

    invoke-virtual {v12}, Landroid/content/pm/SharedLibraryInfo;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v14, v11}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v11
    :try_end_4b3
    .catchall {:try_start_49d .. :try_end_4b3} :catchall_484

    goto :goto_4bb

    :cond_4b4
    move-object/from16 v16, v11

    goto :goto_4b9

    :cond_4b7
    move-object/from16 v16, v11

    :goto_4b9
    move-object/from16 v11, v16

    :goto_4bb
    if-eqz v11, :cond_60a

    :try_start_4bd
    sget-boolean v14, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_4bf
    .catchall {:try_start_4bd .. :try_end_4bf} :catchall_5f9

    if-eqz v14, :cond_4fa

    :try_start_4c1
    const-string v14, "PackageManager"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_4c8
    .catchall {:try_start_4c1 .. :try_end_4c8} :catchall_4eb

    move/from16 v37, v4

    :try_start_4ca
    const-string v4, "Existing package for signature checking: "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4db
    .catchall {:try_start_4ca .. :try_end_4db} :catchall_4dc

    goto :goto_4fc

    :catchall_4dc
    move-exception v0

    move v14, v2

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move/from16 v39, v37

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    goto/16 :goto_1281

    :catchall_4eb
    move-exception v0

    move v14, v2

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v2, v0

    move-object v13, v3

    goto/16 :goto_1281

    :cond_4fa
    move/from16 v37, v4

    :goto_4fc
    :try_start_4fc
    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v4

    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v12, v12, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v12, v11}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v12

    invoke-virtual {v4, v11, v12, v15}, Lcom/android/server/pm/KeySetManagerService;->shouldCheckUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/SharedUserApi;I)Z

    move-result v14
    :try_end_510
    .catchall {:try_start_4fc .. :try_end_510} :catchall_5e8

    if-eqz v14, :cond_57c

    :try_start_512
    invoke-virtual {v4, v11, v7}, Lcom/android/server/pm/KeySetManagerService;->checkUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v14

    if-eqz v14, :cond_51f

    move-object/from16 v38, v5

    move-object/from16 v31, v11

    move v11, v15

    goto/16 :goto_611

    :cond_51f
    new-instance v14, Lcom/android/server/pm/PrepareFailure;
    :try_end_521
    .catchall {:try_start_512 .. :try_end_521} :catchall_56b

    move/from16 v16, v15

    :try_start_523
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_528
    .catchall {:try_start_523 .. :try_end_528} :catchall_559

    move-object/from16 v38, v5

    :try_start_52a
    const-string v5, "Package "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v15, " upgrade keys do not match the previously installed version"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v15, -0x7

    invoke-direct {v14, v15, v5}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v14
    :try_end_547
    .catchall {:try_start_52a .. :try_end_547} :catchall_547

    :catchall_547
    move-exception v0

    move v14, v2

    move/from16 v19, v13

    move/from16 v11, v16

    move/from16 v39, v37

    move-object/from16 v5, v38

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :catchall_559
    move-exception v0

    move-object/from16 v38, v5

    move v14, v2

    move/from16 v19, v13

    move/from16 v11, v16

    move/from16 v39, v37

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :catchall_56b
    move-exception v0

    move-object/from16 v38, v5

    move v14, v2

    move/from16 v19, v13

    move v11, v15

    move/from16 v39, v37

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_57c
    move-object/from16 v38, v5

    move/from16 v16, v15

    :try_start_580
    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5, v7}, Lcom/android/server/pm/PackageManagerService;->getSettingsVersionForPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/pm/ReconcilePackageUtils;->isCompatSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z

    move-result v18

    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5, v7}, Lcom/android/server/pm/PackageManagerService;->getSettingsVersionForPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/pm/ReconcilePackageUtils;->isRecoverSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z

    move-result v19

    const/4 v5, 0x0

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v17
    :try_end_599
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_580 .. :try_end_599} :catch_5d4
    .catchall {:try_start_580 .. :try_end_599} :catchall_5c2

    const/16 v15, 0x8

    move-object v14, v11

    move-object/from16 v31, v11

    move/from16 v11, v16

    move-object v15, v12

    move-object/from16 v16, v5

    move/from16 v20, v13

    :try_start_5a5
    invoke-static/range {v14 .. v20}, Lcom/android/server/pm/PackageManagerServiceUtils;->verifySignatures(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/PackageSetting;Landroid/content/pm/SigningDetails;ZZZ)Z

    move-result v5

    if-eqz v5, :cond_5bd

    iget-object v14, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v14, v14, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v14
    :try_end_5b0
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_5a5 .. :try_end_5b0} :catch_5bf
    .catchall {:try_start_5a5 .. :try_end_5b0} :catchall_651

    :try_start_5b0
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15}, Lcom/android/server/pm/KeySetManagerService;->removeAppKeySetDataLPw(Ljava/lang/String;)V

    monitor-exit v14

    goto :goto_5bd

    :catchall_5b9
    move-exception v0

    move-object v15, v0

    monitor-exit v14
    :try_end_5bc
    .catchall {:try_start_5b0 .. :try_end_5bc} :catchall_5b9

    :try_start_5bc
    throw v15
    :try_end_5bd
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_5bc .. :try_end_5bd} :catch_5bf
    .catchall {:try_start_5bc .. :try_end_5bd} :catchall_651

    :cond_5bd
    :goto_5bd
    goto/16 :goto_611

    :catch_5bf
    move-exception v0

    move-object v5, v0

    goto :goto_5da

    :catchall_5c2
    move-exception v0

    move/from16 v11, v16

    move v14, v2

    move/from16 v19, v13

    move/from16 v39, v37

    move-object/from16 v5, v38

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :catch_5d4
    move-exception v0

    move-object/from16 v31, v11

    move/from16 v11, v16

    move-object v5, v0

    :goto_5da
    :try_start_5da
    new-instance v14, Lcom/android/server/pm/PrepareFailure;

    iget v15, v5, Lcom/android/server/pm/PackageManagerException;->error:I

    move-object/from16 v16, v4

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v14, v15, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v14

    :catchall_5e8
    move-exception v0

    move-object/from16 v38, v5

    move v11, v15

    move v14, v2

    move/from16 v19, v13

    move/from16 v39, v37

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :catchall_5f9
    move-exception v0

    move-object/from16 v38, v5

    move v11, v15

    move v14, v2

    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v19, v13

    move-object v2, v0

    move-object v13, v3

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_60a
    move/from16 v37, v4

    move-object/from16 v38, v5

    move-object/from16 v31, v11

    move v11, v15

    :goto_611
    if-eqz v10, :cond_661

    sget-boolean v4, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v4, :cond_62f

    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Existing package: "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_62f
    invoke-virtual {v10}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    if-eqz v4, :cond_63f

    invoke-virtual {v10}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v4

    move/from16 v24, v4

    :cond_63f
    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v4}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v10, v4, v5}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v4

    iput-object v4, v3, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I
    :try_end_64e
    .catchall {:try_start_5da .. :try_end_64e} :catchall_651

    move/from16 v4, v24

    goto :goto_663

    :catchall_651
    move-exception v0

    move v14, v2

    move/from16 v19, v13

    move/from16 v39, v37

    move-object/from16 v5, v38

    move-object v2, v0

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_661
    move/from16 v4, v24

    :goto_663
    :try_start_663
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPermissionGroups()Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v5
    :try_end_66b
    .catchall {:try_start_663 .. :try_end_66b} :catchall_1257

    const/4 v12, 0x0

    :goto_66c
    if-ge v12, v5, :cond_74e

    nop

    :try_start_66f
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPermissionGroups()Ljava/util/List;

    move-result-object v15

    invoke-interface {v15, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/android/server/pm/pkg/component/ParsedPermissionGroup;

    iget-object v14, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    move-object/from16 v18, v10

    invoke-interface {v15}, Lcom/android/server/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v10
    :try_end_681
    .catchall {:try_start_66f .. :try_end_681} :catchall_739

    move/from16 v19, v13

    const/4 v13, 0x0

    :try_start_684
    invoke-virtual {v14, v10, v13}, Lcom/android/server/pm/PackageManagerService;->getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v10

    if-eqz v10, :cond_718

    invoke-static {v7}, Lcom/android/server/pm/InstallPackageHelper;->cannotInstallWithBadPermissionGroups(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)Z

    move-result v13

    if-eqz v13, :cond_718

    iget-object v13, v10, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;
    :try_end_692
    .catchall {:try_start_684 .. :try_end_692} :catchall_726

    if-nez v2, :cond_6b3

    :try_start_694
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14
    :try_end_69c
    .catchall {:try_start_694 .. :try_end_69c} :catchall_6a3

    if-nez v14, :cond_69f

    goto :goto_6b3

    :cond_69f
    move/from16 v20, v2

    goto/16 :goto_71c

    :catchall_6a3
    move-exception v0

    move v14, v2

    move-object v13, v3

    move/from16 v24, v4

    move/from16 v39, v37

    move-object/from16 v5, v38

    move-object v2, v0

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_6b3
    :goto_6b3
    :try_start_6b3
    invoke-direct {v1, v13, v7, v11}, Lcom/android/server/pm/InstallPackageHelper;->doesSignatureMatchForPermissions(Ljava/lang/String;Lcom/android/server/pm/parsing/pkg/ParsedPackage;I)Z

    move-result v14

    if-eqz v14, :cond_6bc

    move/from16 v20, v2

    goto :goto_71c

    :cond_6bc
    const/4 v14, 0x3

    new-array v14, v14, [Ljava/lang/Object;

    const-string v17, "146211400"

    const/16 v20, 0x0

    aput-object v17, v14, v20

    const/16 v17, -0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v20, 0x1

    aput-object v17, v14, v20

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v17

    const/16 v20, 0x2

    aput-object v17, v14, v20

    move-object/from16 v17, v10

    const v10, 0x534e4554

    invoke-static {v10, v14}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    new-instance v10, Lcom/android/server/pm/PrepareFailure;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6e6
    .catchall {:try_start_6b3 .. :try_end_6e6} :catchall_726

    move/from16 v20, v2

    :try_start_6e8
    const-string v2, "Package "

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, " attempting to redeclare permission group "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v15}, Lcom/android/server/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v14, " already owned by "

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v14, -0x7e

    invoke-direct {v10, v14, v2}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v10
    :try_end_718
    .catchall {:try_start_6e8 .. :try_end_718} :catchall_7bd

    :cond_718
    move/from16 v20, v2

    move-object/from16 v17, v10

    :goto_71c
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v10, v18

    move/from16 v13, v19

    move/from16 v2, v20

    goto/16 :goto_66c

    :catchall_726
    move-exception v0

    move/from16 v20, v2

    move-object v2, v0

    move-object v13, v3

    move/from16 v24, v4

    move/from16 v14, v20

    move/from16 v39, v37

    move-object/from16 v5, v38

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :catchall_739
    move-exception v0

    move/from16 v20, v2

    move/from16 v19, v13

    move-object v2, v0

    move-object v13, v3

    move/from16 v24, v4

    move/from16 v14, v20

    move/from16 v39, v37

    move-object/from16 v5, v38

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_74e
    move/from16 v20, v2

    move-object/from16 v18, v10

    move/from16 v19, v13

    :try_start_754
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPermissions()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/util/ArrayUtils;->size(Ljava/util/Collection;)I

    move-result v2
    :try_end_75c
    .catchall {:try_start_754 .. :try_end_75c} :catchall_1243

    add-int/lit8 v10, v2, -0x1

    :goto_75e
    if-ltz v10, :cond_a03

    :try_start_760
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPermissions()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/pm/pkg/component/ParsedPermission;

    iget-object v13, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v13, v13, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->getPermissionTEMP(Ljava/lang/String;)Lcom/android/server/pm/permission/Permission;

    move-result-object v13

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getProtectionLevel()I

    move-result v14
    :try_end_77a
    .catchall {:try_start_760 .. :try_end_77a} :catchall_9f1

    and-int/lit16 v14, v14, 0x1000

    if-eqz v14, :cond_7ce

    if-nez v4, :cond_7ce

    :try_start_780
    const-string v14, "PackageManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v24, v2

    const-string v2, "Non-System package "

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, " attempting to delcare ephemeral permission "

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v15, "; Removing ephemeral."

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getProtectionLevel()I

    move-result v2

    and-int/lit16 v2, v2, -0x1001

    invoke-static {v12, v2}, Lcom/android/server/pm/pkg/component/ComponentMutateUtils;->setProtectionLevel(Lcom/android/server/pm/pkg/component/ParsedPermission;I)V
    :try_end_7bc
    .catchall {:try_start_780 .. :try_end_7bc} :catchall_7bd

    goto :goto_7d0

    :catchall_7bd
    move-exception v0

    move-object v2, v0

    move-object v13, v3

    move/from16 v24, v4

    move/from16 v14, v20

    move/from16 v39, v37

    move-object/from16 v5, v38

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_7ce
    move/from16 v24, v2

    :goto_7d0
    if-eqz v13, :cond_8ad

    :try_start_7d2
    invoke-virtual {v13}, Lcom/android/server/pm/permission/Permission;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v7, v11}, Lcom/android/server/pm/InstallPackageHelper;->doesSignatureMatchForPermissions(Ljava/lang/String;Lcom/android/server/pm/parsing/pkg/ParsedPackage;I)Z

    move-result v14

    if-nez v14, :cond_858

    const-string v14, "android"

    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_819

    const-string v14, "PackageManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Package "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, " attempting to redeclare system permission "

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v15, "; ignoring new declaration"

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v7, v10}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->removePermission(I)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    goto/16 :goto_8ad

    :cond_819
    new-instance v3, Lcom/android/server/pm/PrepareFailure;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Package "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " attempting to redeclare permission "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " already owned by "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    const/16 v15, -0x70

    invoke-direct {v3, v15, v14}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14, v2}, Lcom/android/server/pm/PrepareFailure;->conflictsWithExistingPermission(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/PrepareFailure;

    move-result-object v3

    throw v3

    :cond_858
    const-string v3, "android"

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8ad

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getProtectionLevel()I

    move-result v3

    and-int/lit8 v3, v3, 0xf

    const/4 v14, 0x1

    if-ne v3, v14, :cond_8ad

    if-eqz v13, :cond_8ad

    invoke-virtual {v13}, Lcom/android/server/pm/permission/Permission;->isRuntime()Z

    move-result v3

    if-nez v3, :cond_8ad

    const-string v3, "PackageManager"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Package "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " trying to change a non-runtime permission "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " to runtime; keeping old protection level"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v14}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    invoke-virtual {v13}, Lcom/android/server/pm/permission/Permission;->getProtectionLevel()I

    move-result v3

    invoke-static {v12, v3}, Lcom/android/server/pm/pkg/component/ComponentMutateUtils;->setProtectionLevel(Lcom/android/server/pm/pkg/component/ParsedPermission;I)V

    :cond_8ad
    :goto_8ad
    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9e4

    invoke-static {v7}, Lcom/android/server/pm/InstallPackageHelper;->cannotInstallWithBadPermissionGroups(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)Z

    move-result v2

    if-eqz v2, :cond_9de

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8bb
    if-ge v3, v5, :cond_8da

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPermissionGroups()Ljava/util/List;

    move-result-object v14

    invoke-interface {v14, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/pm/pkg/component/ParsedPermissionGroup;

    invoke-interface {v14}, Lcom/android/server/pm/pkg/component/ParsedPermissionGroup;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_8d7

    const/4 v2, 0x1

    goto :goto_8da

    :cond_8d7
    add-int/lit8 v3, v3, 0x1

    goto :goto_8bb

    :cond_8da
    :goto_8da
    if-nez v2, :cond_9d6

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x0

    invoke-virtual {v3, v14, v15}, Lcom/android/server/pm/PackageManagerService;->getPermissionGroupInfo(Ljava/lang/String;I)Landroid/content/pm/PermissionGroupInfo;

    move-result-object v3

    if-eqz v3, :cond_97a

    iget-object v15, v3, Landroid/content/pm/PermissionGroupInfo;->packageName:Ljava/lang/String;

    const-string v14, "android"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_970

    invoke-direct {v1, v15, v7, v11}, Lcom/android/server/pm/InstallPackageHelper;->doesSignatureMatchForPermissions(Ljava/lang/String;Lcom/android/server/pm/parsing/pkg/ParsedPackage;I)Z

    move-result v14

    if-eqz v14, :cond_900

    const/4 v2, 0x3

    const v3, 0x534e4554

    const/4 v14, 0x2

    goto/16 :goto_9e9

    :cond_900
    const/4 v14, 0x3

    new-array v14, v14, [Ljava/lang/Object;

    const-string v17, "146211400"

    const/16 v21, 0x0

    aput-object v17, v14, v21

    const/16 v17, -0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v21, 0x1

    aput-object v17, v14, v21

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v17

    const/16 v21, 0x2

    aput-object v17, v14, v21

    move/from16 v40, v2

    const v2, 0x534e4554

    invoke-static {v2, v14}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v3

    const-string v3, "Package "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " attempting to declare permission "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " in group "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " owned by package "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " with incompatible certificate"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v14, -0x7f

    invoke-direct {v2, v14, v3}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :cond_970
    move/from16 v40, v2

    move-object/from16 v41, v3

    const/4 v2, 0x3

    const v3, 0x534e4554

    const/4 v14, 0x2

    goto :goto_9e9

    :cond_97a
    move/from16 v40, v2

    move-object/from16 v41, v3

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "146211400"

    const/4 v14, 0x0

    aput-object v3, v2, v14

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v14, 0x1

    aput-object v3, v2, v14

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v14, 0x2

    aput-object v3, v2, v14

    const v3, 0x534e4554

    invoke-static {v3, v2}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Package "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " attempting to declare permission "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " in non-existing group "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v12}, Lcom/android/server/pm/pkg/component/ParsedPermission;->getGroup()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v14, -0x7f

    invoke-direct {v2, v14, v3}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2
    :try_end_9d6
    .catchall {:try_start_7d2 .. :try_end_9d6} :catchall_9f1

    :cond_9d6
    move/from16 v40, v2

    const/4 v2, 0x3

    const v3, 0x534e4554

    const/4 v14, 0x2

    goto :goto_9e9

    :cond_9de
    const/4 v2, 0x3

    const v3, 0x534e4554

    const/4 v14, 0x2

    goto :goto_9e9

    :cond_9e4
    const/4 v2, 0x3

    const v3, 0x534e4554

    const/4 v14, 0x2

    :goto_9e9
    add-int/lit8 v10, v10, -0x1

    move-object/from16 v3, p2

    move/from16 v2, v24

    goto/16 :goto_75e

    :catchall_9f1
    move-exception v0

    move-object/from16 v13, p2

    move-object v2, v0

    move/from16 v24, v4

    move/from16 v14, v20

    move/from16 v39, v37

    move-object/from16 v5, v38

    move/from16 v37, v6

    move/from16 v38, v9

    goto/16 :goto_1281

    :cond_a03
    move/from16 v24, v2

    :try_start_a05
    monitor-exit v8
    :try_end_a06
    .catchall {:try_start_a05 .. :try_end_a06} :catchall_123f

    if-eqz v4, :cond_a21

    if-nez v6, :cond_a17

    if-nez v9, :cond_a0d

    goto :goto_a21

    :cond_a0d
    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    const-string v3, "Cannot update a system app with an instant app"

    const/16 v5, -0x74

    invoke-direct {v2, v5, v3}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :cond_a17
    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    const-string v3, "Cannot install updates to system apps on sdcard"

    const/16 v5, -0x13

    invoke-direct {v2, v5, v3}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :cond_a21
    :goto_a21
    move-object/from16 v2, p1

    iget-object v3, v2, Lcom/android/server/pm/InstallArgs;->mMoveInfo:Lcom/android/server/pm/MoveInfo;

    const/16 v5, -0x6e

    if-eqz v3, :cond_a7e

    const/4 v3, 0x1

    or-int/lit8 v8, v11, 0x1

    or-int/lit16 v3, v8, 0x100

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v8

    :try_start_a33
    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;
    :try_end_a37
    .catchall {:try_start_a33 .. :try_end_a37} :catchall_a73

    move-object/from16 v12, v38

    :try_start_a39
    invoke-virtual {v10, v12}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v10

    if-nez v10, :cond_a58

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Missing settings for moved package "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11
    :try_end_a52
    .catchall {:try_start_a39 .. :try_end_a52} :catchall_a6f

    move-object/from16 v13, p2

    :try_start_a54
    invoke-virtual {v13, v5, v11}, Lcom/android/server/pm/PackageInstalledInfo;->setError(ILjava/lang/String;)V

    goto :goto_a5a

    :cond_a58
    move-object/from16 v13, p2

    :goto_a5a
    invoke-virtual {v10}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setPrimaryCpuAbi(Ljava/lang/String;)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    move-result-object v11

    invoke-virtual {v10}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbi()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v11, v14}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setSecondaryCpuAbi(Ljava/lang/String;)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    nop

    monitor-exit v8

    move/from16 v18, v4

    goto/16 :goto_af2

    :catchall_a6f
    move-exception v0

    move-object/from16 v13, p2

    goto :goto_a7c

    :catchall_a73
    move-exception v0

    move-object/from16 v13, p2

    move-object/from16 v12, v38

    move-object v5, v0

    :goto_a79
    monitor-exit v8
    :try_end_a7a
    .catchall {:try_start_a54 .. :try_end_a7a} :catchall_a7b

    throw v5

    :catchall_a7b
    move-exception v0

    :goto_a7c
    move-object v5, v0

    goto :goto_a79

    :cond_a7e
    move-object/from16 v13, p2

    move-object/from16 v12, v38

    const/4 v3, 0x1

    or-int/lit8 v8, v11, 0x1

    :try_start_a85
    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v3
    :try_end_a8a
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_a85 .. :try_end_a8a} :catch_120d

    :try_start_a8a
    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10, v12}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v10

    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v11, v12}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    monitor-exit v3
    :try_end_a9d
    .catchall {:try_start_a8a .. :try_end_a9d} :catchall_11f9

    if-eqz v10, :cond_ab9

    :try_start_a9f
    invoke-virtual {v10}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->isUpdatedSystemApp()Z

    move-result v3
    :try_end_aa7
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_a9f .. :try_end_aa7} :catch_aab

    if-eqz v3, :cond_ab9

    const/4 v3, 0x1

    goto :goto_aba

    :catch_aab
    move-exception v0

    move-object v2, v0

    move/from16 v18, v4

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v37

    move/from16 v37, v6

    goto/16 :goto_1219

    :cond_ab9
    const/4 v3, 0x0

    :goto_aba
    :try_start_aba
    iget-object v14, v2, Lcom/android/server/pm/InstallArgs;->mAbiOverride:Ljava/lang/String;

    invoke-static {v14}, Lcom/android/server/pm/PackageManagerServiceUtils;->deriveAbiOverride(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_ac0
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_aba .. :try_end_ac0} :catch_120d

    if-eqz v11, :cond_aca

    :try_start_ac2
    invoke-interface {v11}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v15
    :try_end_ac6
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_ac2 .. :try_end_ac6} :catch_aab

    if-eqz v15, :cond_aca

    const/4 v15, 0x1

    goto :goto_acb

    :cond_aca
    const/4 v15, 0x0

    :goto_acb
    :try_start_acb
    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPackageAbiHelper:Lcom/android/server/pm/PackageAbiHelper;
    :try_end_acd
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_acb .. :try_end_acd} :catch_120d

    if-nez v3, :cond_ad6

    if-eqz v15, :cond_ad2

    goto :goto_ad6

    :cond_ad2
    move/from16 v17, v3

    const/4 v3, 0x0

    goto :goto_ad9

    :cond_ad6
    :goto_ad6
    move/from16 v17, v3

    const/4 v3, 0x1

    :goto_ad9
    move/from16 v18, v4

    :try_start_adb
    invoke-static {}, Lcom/android/server/pm/ScanPackageUtils;->getAppLib32InstallDir()Ljava/io/File;

    move-result-object v4

    invoke-interface {v5, v7, v3, v14, v4}, Lcom/android/server/pm/PackageAbiHelper;->derivePackageAbi(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ZLjava/lang/String;Ljava/io/File;)Landroid/util/Pair;

    move-result-object v3

    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/pm/PackageAbiHelper$Abis;

    invoke-virtual {v4, v7}, Lcom/android/server/pm/PackageAbiHelper$Abis;->applyTo(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)V

    iget-object v4, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;

    invoke-virtual {v4, v7}, Lcom/android/server/pm/PackageAbiHelper$NativeLibraryPaths;->applyTo(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)V
    :try_end_af1
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_adb .. :try_end_af1} :catch_11ee

    move v3, v8

    :goto_af2
    iget v4, v13, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    invoke-virtual {v2, v4, v7}, Lcom/android/server/pm/InstallArgs;->doRename(ILcom/android/server/pm/parsing/pkg/ParsedPackage;)Z

    move-result v4

    if-eqz v4, :cond_11e3

    :try_start_afa
    invoke-direct {v1, v7}, Lcom/android/server/pm/InstallPackageHelper;->setUpFsVerityIfPossible(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    :try_end_afd
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_afa .. :try_end_afd} :catch_11bc
    .catch Ljava/io/IOException; {:try_start_afa .. :try_end_afd} :catch_11bc
    .catch Ljava/security/DigestException; {:try_start_afa .. :try_end_afd} :catch_11bc
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_afa .. :try_end_afd} :catch_11bc

    nop

    const-string v4, "installPackageLI"

    move/from16 v15, v37

    invoke-direct {v1, v12, v15, v4}, Lcom/android/server/pm/InstallPackageHelper;->freezePackageForInstall(Ljava/lang/String;ILjava/lang/String;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v8, 0x0

    move v10, v3

    move/from16 v11, v36

    if-eqz v20, :cond_10cd

    :try_start_b0d
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v14
    :try_end_b11
    .catchall {:try_start_b0d .. :try_end_b11} :catchall_10ba

    move/from16 v16, v5

    :try_start_b13
    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v5
    :try_end_b18
    .catchall {:try_start_b13 .. :try_end_b18} :catchall_10a7

    move/from16 v37, v6

    :try_start_b1a
    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v6, v14}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    monitor-exit v5
    :try_end_b25
    .catchall {:try_start_b1a .. :try_end_b25} :catchall_1086

    :try_start_b25
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isStaticSharedLibrary()Z

    move-result v5
    :try_end_b29
    .catchall {:try_start_b25 .. :try_end_b29} :catchall_1075

    if-eqz v5, :cond_b68

    if-eqz v6, :cond_b63

    and-int/lit8 v5, v15, 0x20

    if-eqz v5, :cond_b36

    move/from16 v17, v8

    move/from16 v38, v9

    goto :goto_b6c

    :cond_b36
    :try_start_b36
    new-instance v5, Lcom/android/server/pm/PrepareFailure;

    move/from16 v17, v8

    const-string v8, "Packages declaring static-shared libs cannot be updated"
    :try_end_b3c
    .catchall {:try_start_b36 .. :try_end_b3c} :catchall_b52

    move/from16 v38, v9

    const/4 v9, -0x5

    :try_start_b3f
    invoke-direct {v5, v9, v8}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v5
    :try_end_b43
    .catchall {:try_start_b3f .. :try_end_b43} :catchall_b43

    :catchall_b43
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v40, v12

    move/from16 v39, v15

    move/from16 v5, v16

    move/from16 v2, v20

    move-object v3, v0

    move-object v12, v4

    goto/16 :goto_11b4

    :catchall_b52
    move-exception v0

    move/from16 v38, v9

    move/from16 v42, v3

    move-object/from16 v40, v12

    move/from16 v39, v15

    move/from16 v5, v16

    move/from16 v2, v20

    move-object v3, v0

    move-object v12, v4

    goto/16 :goto_11b4

    :cond_b63
    move/from16 v17, v8

    move/from16 v38, v9

    goto :goto_b6c

    :cond_b68
    move/from16 v17, v8

    move/from16 v38, v9

    :goto_b6c
    and-int/lit16 v5, v3, 0x2000

    if-eqz v5, :cond_b72

    const/4 v5, 0x1

    goto :goto_b73

    :cond_b72
    const/4 v5, 0x0

    :goto_b73
    :try_start_b73
    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v8
    :try_end_b78
    .catchall {:try_start_b73 .. :try_end_b78} :catchall_1066

    :try_start_b78
    sget-boolean v9, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_b7a
    .catchall {:try_start_b78 .. :try_end_b7a} :catchall_1051

    if-eqz v9, :cond_bd4

    :try_start_b7c
    const-string v9, "PackageManager"
    :try_end_b7e
    .catchall {:try_start_b7c .. :try_end_b7e} :catchall_bc2

    move/from16 v24, v10

    :try_start_b80
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_b85
    .catchall {:try_start_b80 .. :try_end_b85} :catchall_bb2

    move/from16 v25, v11

    :try_start_b87
    const-string/jumbo v11, "replacePackageLI: new="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", old="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ba3
    .catchall {:try_start_b87 .. :try_end_ba3} :catchall_ba4

    goto :goto_bd8

    :catchall_ba4
    move-exception v0

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move-object/from16 v40, v12

    move/from16 v39, v15

    goto/16 :goto_1061

    :catchall_bb2
    move-exception v0

    move/from16 v25, v11

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move-object/from16 v40, v12

    move/from16 v39, v15

    goto/16 :goto_1061

    :catchall_bc2
    move-exception v0

    move/from16 v24, v10

    move/from16 v25, v11

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move-object/from16 v40, v12

    move/from16 v39, v15

    goto/16 :goto_1061

    :cond_bd4
    move/from16 v24, v10

    move/from16 v25, v11

    :goto_bd8
    :try_start_bd8
    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v9, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v9, v14}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v9

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10, v9}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/PackageSetting;

    move-result-object v10

    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v11, v9}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v11

    move-object/from16 v27, v10

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v10

    invoke-virtual {v10, v9, v11, v3}, Lcom/android/server/pm/KeySetManagerService;->shouldCheckUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/SharedUserApi;I)Z

    move-result v31
    :try_end_bfe
    .catchall {:try_start_bd8 .. :try_end_bfe} :catchall_1044

    if-eqz v31, :cond_c3c

    :try_start_c00
    invoke-virtual {v10, v9, v7}, Lcom/android/server/pm/KeySetManagerService;->checkUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v31

    if-eqz v31, :cond_c0e

    move-object/from16 v31, v10

    move-object/from16 v32, v11

    move-object/from16 v40, v12

    goto/16 :goto_c95

    :cond_c0e
    move-object/from16 v31, v10

    new-instance v10, Lcom/android/server/pm/PrepareFailure;

    move-object/from16 v32, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_c19
    .catchall {:try_start_c00 .. :try_end_c19} :catchall_c2e

    move-object/from16 v40, v12

    :try_start_c1b
    const-string v12, "New package not signed by keys specified by upgrade-keysets: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v12, -0x7

    invoke-direct {v10, v12, v11}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v10
    :try_end_c2e
    .catchall {:try_start_c1b .. :try_end_c2e} :catchall_c85

    :catchall_c2e
    move-exception v0

    move-object/from16 v40, v12

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move/from16 v39, v15

    goto/16 :goto_1061

    :cond_c3c
    move-object/from16 v31, v10

    move-object/from16 v32, v11

    move-object/from16 v40, v12

    :try_start_c42
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v10

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v10, v11, v12}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v41
    :try_end_c4f
    .catchall {:try_start_c42 .. :try_end_c4f} :catchall_1039

    if-nez v41, :cond_c91

    const/16 v12, 0x8

    :try_start_c53
    invoke-virtual {v11, v10, v12}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v12

    if-nez v12, :cond_c80

    if-eqz v19, :cond_c62

    invoke-virtual {v11, v10}, Landroid/content/pm/SigningDetails;->hasAncestorOrSelf(Landroid/content/pm/SigningDetails;)Z

    move-result v12

    if-eqz v12, :cond_c62

    goto :goto_c95

    :cond_c62
    new-instance v12, Lcom/android/server/pm/PrepareFailure;

    move-object/from16 v39, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v41, v11

    const-string v11, "New package has a different signature: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, -0x7

    invoke-direct {v12, v11, v10}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v12
    :try_end_c80
    .catchall {:try_start_c53 .. :try_end_c80} :catchall_c85

    :cond_c80
    move-object/from16 v39, v10

    move-object/from16 v41, v11

    goto :goto_c95

    :catchall_c85
    move-exception v0

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move/from16 v39, v15

    goto/16 :goto_1061

    :cond_c91
    move-object/from16 v39, v10

    move-object/from16 v41, v11

    :goto_c95
    :try_start_c95
    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getRestrictUpdateHash()[B

    move-result-object v10
    :try_end_c99
    .catchall {:try_start_c95 .. :try_end_c99} :catchall_1039

    if-eqz v10, :cond_d40

    :try_start_c9b
    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v10
    :try_end_c9f
    .catchall {:try_start_c9b .. :try_end_c9f} :catchall_d34

    if-eqz v10, :cond_d40

    :try_start_ca1
    const-string v10, "SHA-512"

    invoke-static {v10}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v10

    new-instance v11, Ljava/io/File;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v11}, Lcom/android/server/pm/InstallPackageHelper;->updateDigest(Ljava/security/MessageDigest;Ljava/io/File;)V

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_ce0

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11
    :try_end_cc2
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_ca1 .. :try_end_cc2} :catch_d16
    .catch Ljava/io/IOException; {:try_start_ca1 .. :try_end_cc2} :catch_d16
    .catchall {:try_start_ca1 .. :try_end_cc2} :catchall_d34

    move/from16 v39, v15

    const/4 v15, 0x0

    :goto_cc5
    if-ge v15, v12, :cond_ce2

    :try_start_cc7
    aget-object v30, v11, v15

    move-object/from16 v41, v30

    move-object/from16 v30, v11

    new-instance v11, Ljava/io/File;

    move/from16 v42, v12

    move-object/from16 v12, v41

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v10, v11}, Lcom/android/server/pm/InstallPackageHelper;->updateDigest(Ljava/security/MessageDigest;Ljava/io/File;)V

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v11, v30

    move/from16 v12, v42

    goto :goto_cc5

    :cond_ce0
    move/from16 v39, v15

    :cond_ce2
    invoke-virtual {v10}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v11
    :try_end_ce6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_cc7 .. :try_end_ce6} :catch_d13
    .catch Ljava/io/IOException; {:try_start_cc7 .. :try_end_ce6} :catch_d13
    .catchall {:try_start_cc7 .. :try_end_ce6} :catchall_d4d

    nop

    :try_start_ce7
    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getRestrictUpdateHash()[B

    move-result-object v10

    invoke-static {v10, v11}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v10

    if-eqz v10, :cond_cf9

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getRestrictUpdateHash()[B

    move-result-object v10

    invoke-interface {v7, v10}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setRestrictUpdateHash([B)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    goto :goto_d42

    :cond_cf9
    new-instance v10, Lcom/android/server/pm/PrepareFailure;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "New package fails restrict-update check: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v15, -0x2

    invoke-direct {v10, v15, v12}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v10

    :catch_d13
    move-exception v0

    move-object v10, v0

    goto :goto_d1a

    :catch_d16
    move-exception v0

    move/from16 v39, v15

    move-object v10, v0

    :goto_d1a
    new-instance v11, Lcom/android/server/pm/PrepareFailure;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Could not compute hash: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v15, -0x2

    invoke-direct {v11, v15, v12}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v11
    :try_end_d34
    .catchall {:try_start_ce7 .. :try_end_d34} :catchall_d4d

    :catchall_d34
    move-exception v0

    move/from16 v39, v15

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    goto/16 :goto_1061

    :cond_d40
    move/from16 v39, v15

    :goto_d42
    :try_start_d42
    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v10
    :try_end_d46
    .catchall {:try_start_d42 .. :try_end_d46} :catchall_1030

    if-eqz v10, :cond_d57

    :try_start_d48
    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v10
    :try_end_d4c
    .catchall {:try_start_d48 .. :try_end_d4c} :catchall_d4d

    goto :goto_d59

    :catchall_d4d
    move-exception v0

    move-object v2, v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    goto/16 :goto_1061

    :cond_d57
    :try_start_d57
    const-string v10, "<nothing>"

    :goto_d59
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v11
    :try_end_d5d
    .catchall {:try_start_d57 .. :try_end_d5d} :catchall_1030

    if-eqz v11, :cond_d64

    :try_start_d5f
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSharedUserId()Ljava/lang/String;

    move-result-object v11
    :try_end_d63
    .catchall {:try_start_d5f .. :try_end_d63} :catchall_d4d

    goto :goto_d66

    :cond_d64
    :try_start_d64
    const-string v11, "<nothing>"

    :goto_d66
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_ff3

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isLeavingSharedUid()Z

    move-result v12
    :try_end_d70
    .catchall {:try_start_d64 .. :try_end_d70} :catchall_1030

    if-eqz v12, :cond_db8

    :try_start_d72
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isLeavingSharedUid()Z

    move-result v12

    if-eqz v12, :cond_d7b

    move-object/from16 v41, v4

    goto :goto_dba

    :cond_d7b
    new-instance v12, Lcom/android/server/pm/PrepareFailure;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_d82
    .catchall {:try_start_d72 .. :try_end_d82} :catchall_dae

    move-object/from16 v41, v4

    :try_start_d84
    const-string v4, "Package "

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v15, " attempting to rejoin "

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v15, -0x18

    invoke-direct {v12, v15, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v12
    :try_end_da6
    .catchall {:try_start_d84 .. :try_end_da6} :catchall_da6

    :catchall_da6
    move-exception v0

    move-object v2, v0

    move/from16 v42, v3

    move/from16 v30, v5

    goto/16 :goto_1061

    :catchall_dae
    move-exception v0

    move-object/from16 v41, v4

    move-object v2, v0

    move/from16 v42, v3

    move/from16 v30, v5

    goto/16 :goto_1061

    :cond_db8
    move-object/from16 v41, v4

    :goto_dba
    :try_start_dba
    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v4}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v4

    const/4 v12, 0x1

    invoke-virtual {v9, v4, v12}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v15

    move-object v12, v15

    const/4 v15, 0x0

    invoke-virtual {v9, v4, v15}, Lcom/android/server/pm/PackageSetting;->queryInstalledUsers([IZ)[I

    move-result-object v23
    :try_end_dcd
    .catchall {:try_start_dba .. :try_end_dcd} :catchall_feb

    move-object/from16 v28, v23

    if-eqz v5, :cond_e6e

    :try_start_dd1
    iget-object v15, v2, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    if-eqz v15, :cond_e23

    iget-object v15, v2, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v15}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v15
    :try_end_ddb
    .catchall {:try_start_dd1 .. :try_end_ddb} :catchall_e66

    move/from16 v30, v5

    const/4 v5, -0x1

    if-ne v15, v5, :cond_de3

    move-object/from16 v29, v11

    goto :goto_e27

    :cond_de3
    :try_start_de3
    iget-object v5, v2, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v5

    invoke-virtual {v9, v5}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v5

    if-eqz v5, :cond_df1

    goto/16 :goto_e72

    :cond_df1
    const-string v5, "PackageManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v29, v11

    const-string v11, "Can\'t replace full app with instant app: "

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, " for user: "

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    iget-object v15, v2, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v15}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v5, v11}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Lcom/android/server/pm/PrepareFailure;

    const/16 v11, -0x74

    invoke-direct {v5, v11}, Lcom/android/server/pm/PrepareFailure;-><init>(I)V

    throw v5

    :cond_e23
    move/from16 v30, v5

    move-object/from16 v29, v11

    :goto_e27
    array-length v5, v4

    const/4 v11, 0x0

    :goto_e29
    if-ge v11, v5, :cond_e72

    aget v15, v4, v11

    invoke-virtual {v9, v15}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v42

    if-eqz v42, :cond_e36

    add-int/lit8 v11, v11, 0x1

    goto :goto_e29

    :cond_e36
    const-string v5, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t replace full app with instant app: "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " for user: "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    const/16 v5, -0x74

    invoke-direct {v2, v5}, Lcom/android/server/pm/PrepareFailure;-><init>(I)V

    throw v2
    :try_end_e60
    .catchall {:try_start_de3 .. :try_end_e60} :catchall_e60

    :catchall_e60
    move-exception v0

    move-object v2, v0

    move/from16 v42, v3

    goto/16 :goto_1061

    :catchall_e66
    move-exception v0

    move/from16 v30, v5

    move-object v2, v0

    move/from16 v42, v3

    goto/16 :goto_1061

    :cond_e6e
    move/from16 v30, v5

    move-object/from16 v29, v11

    :cond_e72
    :goto_e72
    :try_start_e72
    monitor-exit v8
    :try_end_e73
    .catchall {:try_start_e72 .. :try_end_e73} :catchall_fe5

    :try_start_e73
    new-instance v2, Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v2, v5}, Lcom/android/server/pm/PackageRemovedInfo;-><init>(Lcom/android/server/pm/PackageSender;)V

    iput-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v5

    iput v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    invoke-virtual {v9}, Lcom/android/server/pm/PackageSetting;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v5

    iget-object v5, v5, Lcom/android/server/pm/InstallSource;->installerPackageName:Ljava/lang/String;

    iput-object v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getStaticSharedLibName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_ea0

    const/4 v5, 0x1

    goto :goto_ea1

    :cond_ea0
    const/4 v5, 0x0

    :goto_ea1
    iput-boolean v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mIsStaticSharedLib:Z

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    const/4 v5, 0x1

    iput-boolean v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mIsUpdate:Z

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iput-object v12, v2, Lcom/android/server/pm/PackageRemovedInfo;->mOrigUsers:[I

    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    new-instance v5, Landroid/util/SparseArray;

    array-length v8, v12

    invoke-direct {v5, v8}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mInstallReasons:Landroid/util/SparseArray;

    const/4 v2, 0x0

    :goto_eb7
    array-length v5, v12
    :try_end_eb8
    .catchall {:try_start_e73 .. :try_end_eb8} :catchall_fd9

    if-ge v2, v5, :cond_eda

    :try_start_eba
    aget v5, v12, v2

    iget-object v8, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v8, v8, Lcom/android/server/pm/PackageRemovedInfo;->mInstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v9, v5}, Lcom/android/server/pm/PackageSetting;->getInstallReason(I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v5, v10}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_ecb
    .catchall {:try_start_eba .. :try_end_ecb} :catchall_ece

    add-int/lit8 v2, v2, 0x1

    goto :goto_eb7

    :catchall_ece
    move-exception v0

    move/from16 v42, v3

    move/from16 v5, v16

    move/from16 v2, v20

    move-object/from16 v12, v41

    move-object v3, v0

    goto/16 :goto_11b4

    :cond_eda
    :try_start_eda
    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    new-instance v5, Landroid/util/SparseArray;

    move-object/from16 v8, v28

    array-length v10, v8

    invoke-direct {v5, v10}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mUninstallReasons:Landroid/util/SparseArray;

    const/4 v2, 0x0

    :goto_ee7
    array-length v5, v8
    :try_end_ee8
    .catchall {:try_start_eda .. :try_end_ee8} :catchall_fd9

    if-ge v2, v5, :cond_efe

    :try_start_eea
    aget v5, v8, v2

    iget-object v10, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v10, v10, Lcom/android/server/pm/PackageRemovedInfo;->mUninstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v9, v5}, Lcom/android/server/pm/PackageSetting;->getUninstallReason(I)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v5, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_efb
    .catchall {:try_start_eea .. :try_end_efb} :catchall_ece

    add-int/lit8 v2, v2, 0x1

    goto :goto_ee7

    :cond_efe
    :try_start_efe
    iget-object v2, v13, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v5

    iput-boolean v5, v2, Lcom/android/server/pm/PackageRemovedInfo;->mIsExternal:Z

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v2

    if-eqz v2, :cond_fa1

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isPrivileged()Z

    move-result v5

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isOem()Z

    move-result v10

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isVendor()Z

    move-result v11

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isProduct()Z

    move-result v15

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isOdm()Z

    move-result v17

    invoke-interface {v6}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystemExt()Z

    move-result v22

    move/from16 v28, v36

    const/high16 v21, 0x10000

    or-int v21, v3, v21

    if-eqz v5, :cond_f2f

    const/high16 v29, 0x20000

    goto :goto_f31

    :cond_f2f
    const/16 v29, 0x0

    :goto_f31
    or-int v21, v21, v29

    if-eqz v10, :cond_f38

    const/high16 v29, 0x40000

    goto :goto_f3a

    :cond_f38
    const/16 v29, 0x0

    :goto_f3a
    or-int v21, v21, v29

    if-eqz v11, :cond_f41

    const/high16 v29, 0x80000

    goto :goto_f43

    :cond_f41
    const/16 v29, 0x0

    :goto_f43
    or-int v21, v21, v29

    if-eqz v15, :cond_f4a

    const/high16 v29, 0x100000

    goto :goto_f4c

    :cond_f4a
    const/16 v29, 0x0

    :goto_f4c
    or-int v21, v21, v29

    if-eqz v17, :cond_f53

    const/high16 v29, 0x400000

    goto :goto_f55

    :cond_f53
    const/16 v29, 0x0

    :goto_f55
    or-int v21, v21, v29

    if-eqz v22, :cond_f5c

    move/from16 v23, v26

    goto :goto_f5e

    :cond_f5c
    const/16 v23, 0x0

    :goto_f5e
    or-int v21, v21, v23

    sget-boolean v23, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v23, :cond_f8e

    move/from16 v23, v2

    const-string v2, "PackageManager"
    :try_end_f68
    .catchall {:try_start_efe .. :try_end_f68} :catchall_fd9

    move/from16 v42, v3

    :try_start_f6a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v4

    const-string/jumbo v4, "replaceSystemPackageLI: new="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", old="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f94

    :cond_f8e
    move/from16 v23, v2

    move/from16 v42, v3

    move-object/from16 v26, v4

    :goto_f94
    const/4 v2, 0x1

    invoke-virtual {v13, v2}, Lcom/android/server/pm/PackageInstalledInfo;->setReturnCode(I)V
    :try_end_f98
    .catchall {:try_start_f6a .. :try_end_f98} :catchall_109a

    move/from16 v2, v28

    move/from16 v3, v21

    move v11, v2

    move v10, v3

    move/from16 v2, v20

    goto :goto_fd3

    :cond_fa1
    move/from16 v23, v2

    move/from16 v42, v3

    move-object/from16 v26, v4

    const/4 v2, 0x1

    :try_start_fa8
    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v3, :cond_fcf

    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "replaceNonSystemPackageLI: new="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", old="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_fcf
    .catchall {:try_start_fa8 .. :try_end_fcf} :catchall_1106

    :cond_fcf
    move/from16 v10, v24

    move/from16 v11, v25

    :goto_fd3
    move/from16 v8, v23

    move-object/from16 v3, v27

    goto/16 :goto_112f

    :catchall_fd9
    move-exception v0

    move/from16 v42, v3

    move-object v3, v0

    move/from16 v5, v16

    move/from16 v2, v20

    move-object/from16 v12, v41

    goto/16 :goto_11b4

    :catchall_fe5
    move-exception v0

    move/from16 v42, v3

    move-object v2, v0

    goto/16 :goto_1061

    :catchall_feb
    move-exception v0

    move/from16 v42, v3

    move/from16 v30, v5

    move-object v2, v0

    goto/16 :goto_1061

    :cond_ff3
    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move-object/from16 v29, v11

    :try_start_ffb
    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Package "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " shared user changed from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v4, v29

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v5, -0x18

    invoke-direct {v2, v5, v3}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :catchall_1030
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move-object v2, v0

    goto :goto_1061

    :catchall_1039
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move/from16 v39, v15

    move-object v2, v0

    goto :goto_1061

    :catchall_1044
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v2, v0

    goto :goto_1061

    :catchall_1051
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v30, v5

    move/from16 v24, v10

    move/from16 v25, v11

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v2, v0

    :goto_1061
    monitor-exit v8
    :try_end_1062
    .catchall {:try_start_ffb .. :try_end_1062} :catchall_1063

    :try_start_1062
    throw v2
    :try_end_1063
    .catchall {:try_start_1062 .. :try_end_1063} :catchall_109a

    :catchall_1063
    move-exception v0

    move-object v2, v0

    goto :goto_1061

    :catchall_1066
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v3, v0

    move-object v12, v4

    move/from16 v5, v16

    move/from16 v2, v20

    goto/16 :goto_11b4

    :catchall_1075
    move-exception v0

    move/from16 v42, v3

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v3, v0

    move-object v12, v4

    move/from16 v5, v16

    move/from16 v2, v20

    goto/16 :goto_11b4

    :catchall_1086
    move-exception v0

    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v17, v8

    move/from16 v38, v9

    move/from16 v24, v10

    move/from16 v25, v11

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v2, v0

    :goto_1098
    :try_start_1098
    monitor-exit v5
    :try_end_1099
    .catchall {:try_start_1098 .. :try_end_1099} :catchall_10a4

    :try_start_1099
    throw v2
    :try_end_109a
    .catchall {:try_start_1099 .. :try_end_109a} :catchall_109a

    :catchall_109a
    move-exception v0

    move-object v3, v0

    move/from16 v5, v16

    move/from16 v2, v20

    move-object/from16 v12, v41

    goto/16 :goto_11b4

    :catchall_10a4
    move-exception v0

    move-object v2, v0

    goto :goto_1098

    :catchall_10a7
    move-exception v0

    move/from16 v42, v3

    move/from16 v37, v6

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v3, v0

    move-object v12, v4

    move/from16 v5, v16

    move/from16 v2, v20

    goto/16 :goto_11b4

    :catchall_10ba
    move-exception v0

    move/from16 v42, v3

    move/from16 v16, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v15

    move-object v3, v0

    move-object v12, v4

    move/from16 v2, v20

    goto/16 :goto_11b4

    :cond_10cd
    move/from16 v42, v3

    move-object/from16 v41, v4

    move/from16 v16, v5

    move/from16 v37, v6

    move/from16 v17, v8

    move/from16 v38, v9

    move/from16 v24, v10

    move/from16 v25, v11

    move-object/from16 v40, v12

    move/from16 v39, v15

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x0

    :try_start_10e5
    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v3

    sget-boolean v4, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_10eb
    .catchall {:try_start_10e5 .. :try_end_10eb} :catchall_11ae

    if-eqz v4, :cond_110e

    :try_start_10ed
    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "installNewPackageLI: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1105
    .catchall {:try_start_10ed .. :try_end_1105} :catchall_1106

    goto :goto_110e

    :catchall_1106
    move-exception v0

    move-object v3, v0

    move/from16 v5, v16

    move-object/from16 v12, v41

    goto/16 :goto_11b4

    :cond_110e
    :goto_110e
    :try_start_110e
    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4
    :try_end_1113
    .catchall {:try_start_110e .. :try_end_1113} :catchall_11ae

    :try_start_1113
    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v5, v3}, Lcom/android/server/pm/Settings;->getRenamedPackageLPr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_117a

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v8, v3}, Lcom/android/server/utils/WatchedArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1158

    monitor-exit v4
    :try_end_1128
    .catchall {:try_start_1113 .. :try_end_1128} :catchall_11a0

    move-object v3, v10

    move/from16 v8, v17

    move/from16 v10, v24

    move/from16 v11, v25

    :goto_112f
    const/4 v5, 0x0

    :try_start_1130
    new-instance v4, Lcom/android/server/pm/PrepareResult;

    move-object/from16 v23, v4

    move/from16 v24, v2

    move/from16 v25, v10

    move/from16 v26, v11

    move-object/from16 v27, v6

    move-object/from16 v28, v7

    move/from16 v29, v2

    move/from16 v30, v8

    move-object/from16 v31, v9

    move-object/from16 v32, v3

    invoke-direct/range {v23 .. v32}, Lcom/android/server/pm/PrepareResult;-><init>(ZIILcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/parsing/pkg/ParsedPackage;ZZLcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;)V
    :try_end_1149
    .catchall {:try_start_1130 .. :try_end_1149} :catchall_1153

    move-object/from16 v12, v41

    iput-object v12, v13, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v5, :cond_1152

    invoke-virtual {v12}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_1152
    return-object v4

    :catchall_1153
    move-exception v0

    move-object/from16 v12, v41

    move-object v3, v0

    goto :goto_11b4

    :cond_1158
    move-object/from16 v12, v41

    :try_start_115a
    new-instance v8, Lcom/android/server/pm/PrepareFailure;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Attempt to re-install "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " without first uninstalling."

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v14, -0x1

    invoke-direct {v8, v14, v11}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v8

    :cond_117a
    move-object/from16 v12, v41

    new-instance v8, Lcom/android/server/pm/PrepareFailure;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Attempt to re-install "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, " without first uninstalling package running as "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v14, -0x1

    invoke-direct {v8, v14, v11}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v8

    :catchall_11a0
    move-exception v0

    move-object/from16 v12, v41

    move-object v5, v0

    :goto_11a4
    monitor-exit v4
    :try_end_11a5
    .catchall {:try_start_115a .. :try_end_11a5} :catchall_11ab

    :try_start_11a5
    throw v5
    :try_end_11a6
    .catchall {:try_start_11a5 .. :try_end_11a6} :catchall_11a6

    :catchall_11a6
    move-exception v0

    move-object v3, v0

    move/from16 v5, v16

    goto :goto_11b4

    :catchall_11ab
    move-exception v0

    move-object v5, v0

    goto :goto_11a4

    :catchall_11ae
    move-exception v0

    move-object/from16 v12, v41

    move-object v3, v0

    move/from16 v5, v16

    :goto_11b4
    iput-object v12, v13, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v5, :cond_11bb

    invoke-virtual {v12}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_11bb
    throw v3

    :catch_11bc
    move-exception v0

    move/from16 v42, v3

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v37

    move/from16 v37, v6

    move-object v2, v0

    new-instance v3, Lcom/android/server/pm/PrepareFailure;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to set up verity: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, -0x6e

    invoke-direct {v3, v5, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v3

    :cond_11e3
    move/from16 v42, v3

    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    const/4 v3, -0x4

    const-string v4, "Failed rename"

    invoke-direct {v2, v3, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :catch_11ee
    move-exception v0

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v37

    move/from16 v37, v6

    move-object v2, v0

    goto :goto_1219

    :catchall_11f9
    move-exception v0

    move/from16 v18, v4

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v37

    move/from16 v37, v6

    move-object v2, v0

    :goto_1205
    :try_start_1205
    monitor-exit v3
    :try_end_1206
    .catchall {:try_start_1205 .. :try_end_1206} :catchall_120a

    :try_start_1206
    throw v2
    :try_end_1207
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_1206 .. :try_end_1207} :catch_1207

    :catch_1207
    move-exception v0

    move-object v2, v0

    goto :goto_1219

    :catchall_120a
    move-exception v0

    move-object v2, v0

    goto :goto_1205

    :catch_120d
    move-exception v0

    move/from16 v18, v4

    move/from16 v38, v9

    move-object/from16 v40, v12

    move/from16 v39, v37

    move/from16 v37, v6

    move-object v2, v0

    :goto_1219
    const-string v3, "PackageManager"

    const-string v4, "Error deriving application ABI"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v3, Lcom/android/server/pm/PrepareFailure;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error deriving application ABI: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v5, -0x6e

    invoke-direct {v3, v5, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v3

    :catchall_123f
    move-exception v0

    move-object/from16 v13, p2

    goto :goto_1245

    :catchall_1243
    move-exception v0

    move-object v13, v3

    :goto_1245
    move/from16 v18, v4

    move/from16 v39, v37

    move-object/from16 v40, v38

    move/from16 v37, v6

    move/from16 v38, v9

    move-object v2, v0

    move/from16 v24, v18

    move/from16 v14, v20

    move-object/from16 v5, v40

    goto :goto_1281

    :catchall_1257
    move-exception v0

    move/from16 v20, v2

    move/from16 v18, v4

    move/from16 v19, v13

    move/from16 v39, v37

    move-object/from16 v40, v38

    move-object v13, v3

    move/from16 v37, v6

    move/from16 v38, v9

    move-object v2, v0

    move/from16 v24, v18

    move/from16 v14, v20

    move-object/from16 v5, v40

    goto :goto_1281

    :catchall_126f
    move-exception v0

    move/from16 v20, v2

    move/from16 v39, v4

    move-object/from16 v40, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    move-object v2, v0

    move/from16 v14, v20

    :goto_1281
    :try_start_1281
    monitor-exit v8
    :try_end_1282
    .catchall {:try_start_1281 .. :try_end_1282} :catchall_1283

    throw v2

    :catchall_1283
    move-exception v0

    move-object v2, v0

    goto :goto_1281

    :cond_1286
    move/from16 v39, v4

    move/from16 v37, v6

    move/from16 v19, v13

    move-object v13, v3

    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    const/16 v3, -0x73

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Installing "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " is not allowed by enterprise restriction"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :cond_12ae
    move/from16 v39, v4

    move/from16 v19, v13

    move-object v13, v3

    new-instance v2, Lcom/android/server/pm/PrepareFailure;

    const-string v3, "Failed collect during installPackageLI"

    invoke-interface/range {v17 .. v17}, Landroid/content/pm/parsing/result/ParseResult;->getException()Ljava/lang/Exception;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/android/server/pm/PrepareFailure;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v2

    :catchall_12bf
    move-exception v0

    move/from16 v39, v4

    move-object/from16 v33, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v34, v10

    move/from16 v36, v11

    move/from16 v35, v12

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    move-object v2, v0

    if-eqz v14, :cond_12de

    :try_start_12d5
    invoke-virtual {v14}, Lcom/android/server/pm/parsing/PackageParser2;->close()V
    :try_end_12d8
    .catchall {:try_start_12d5 .. :try_end_12d8} :catchall_12d9

    goto :goto_12de

    :catchall_12d9
    move-exception v0

    move-object v3, v0

    :try_start_12db
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12de
    :goto_12de
    throw v2
    :try_end_12df
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_12db .. :try_end_12df} :catch_12df
    .catchall {:try_start_12db .. :try_end_12df} :catchall_1313

    :catch_12df
    move-exception v0

    move-object v2, v0

    goto :goto_130b

    :catchall_12e2
    move-exception v0

    move/from16 v39, v4

    move-object/from16 v33, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v34, v10

    move/from16 v36, v11

    move/from16 v35, v12

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    move-object v2, v0

    goto :goto_1315

    :catch_12f7
    move-exception v0

    move/from16 v39, v4

    move-object/from16 v33, v5

    move/from16 v37, v6

    move/from16 v38, v9

    move/from16 v34, v10

    move/from16 v36, v11

    move/from16 v35, v12

    move/from16 v19, v13

    move v11, v15

    move-object v13, v3

    move-object v2, v0

    :goto_130b
    :try_start_130b
    new-instance v3, Lcom/android/server/pm/PrepareFailure;

    const-string v4, "Failed parse during installPackageLI"

    invoke-direct {v3, v4, v2}, Lcom/android/server/pm/PrepareFailure;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v3
    :try_end_1313
    .catchall {:try_start_130b .. :try_end_1313} :catchall_1313

    :catchall_1313
    move-exception v0

    move-object v2, v0

    :goto_1315
    const-wide/32 v3, 0x40000

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    throw v2
.end method

.method private scanPackageNewLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IIJLandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanResult;
    .registers 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v15, p1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/InstallPackageHelper;->prepareInitialScanRequest(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanRequest;

    move-result-object v14

    iget-object v13, v14, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v12, v14, Lcom/android/server/pm/ScanRequest;->mDisabledPkgSetting:Lcom/android/server/pm/PackageSetting;

    if-eqz v13, :cond_24

    invoke-virtual {v13}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->isUpdatedSystemApp()Z

    move-result v0

    move v11, v0

    goto :goto_2a

    :cond_24
    if-eqz v12, :cond_28

    const/4 v0, 0x1

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    :goto_29
    move v11, v0

    :goto_2a
    move-object/from16 v1, p0

    move/from16 v2, p3

    move-object v3, v13

    move-object v4, v12

    move-object/from16 v5, p6

    move-object/from16 v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/InstallPackageHelper;->adjustScanFlags(ILcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Landroid/os/UserHandle;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)I

    move-result v1

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getPlatformPackage()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    invoke-static {v15, v1, v0, v11}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/server/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/parsing/pkg/AndroidPackage;Z)V

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v2

    move/from16 v3, p2

    :try_start_48
    invoke-direct {v7, v15, v3, v1}, Lcom/android/server/pm/InstallPackageHelper;->assertPackageIsValid(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)V

    new-instance v0, Lcom/android/server/pm/ScanRequest;

    iget-object v10, v14, Lcom/android/server/pm/ScanRequest;->mOldSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    iget-object v4, v14, Lcom/android/server/pm/ScanRequest;->mOldPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v5, v14, Lcom/android/server/pm/ScanRequest;->mSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    iget-object v6, v14, Lcom/android/server/pm/ScanRequest;->mOriginalPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v9, v14, Lcom/android/server/pm/ScanRequest;->mRealPkgName:Ljava/lang/String;

    iget-boolean v8, v14, Lcom/android/server/pm/ScanRequest;->mIsPlatformPackage:Z
    :try_end_59
    .catchall {:try_start_48 .. :try_end_59} :catchall_8a

    move/from16 v19, v8

    move-object v8, v0

    move-object/from16 v16, v9

    move-object/from16 v9, p1

    move/from16 v22, v11

    move-object v11, v4

    move-object v4, v12

    move-object v12, v13

    move-object/from16 v23, v13

    move-object v13, v5

    move-object v5, v14

    move-object v14, v4

    move-object v15, v6

    move/from16 v17, p2

    move/from16 v18, p3

    move-object/from16 v20, p6

    move-object/from16 v21, p7

    :try_start_73
    invoke-direct/range {v8 .. v21}, Lcom/android/server/pm/ScanRequest;-><init>(Lcom/android/server/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Ljava/lang/String;IIZLandroid/os/UserHandle;Ljava/lang/String;)V

    iget-object v6, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    iget-object v8, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-boolean v8, v8, Lcom/android/server/pm/PackageManagerService;->mFactoryTest:Z
    :try_end_7e
    .catchall {:try_start_73 .. :try_end_7e} :catchall_86

    move-wide/from16 v9, p4

    :try_start_80
    invoke-static {v0, v6, v8, v9, v10}, Lcom/android/server/pm/ScanPackageUtils;->scanPackageOnlyLI(Lcom/android/server/pm/ScanRequest;Lcom/android/server/pm/PackageManagerServiceInjector;ZJ)Lcom/android/server/pm/ScanResult;

    move-result-object v6

    monitor-exit v2

    return-object v6

    :catchall_86
    move-exception v0

    move-wide/from16 v9, p4

    goto :goto_93

    :catchall_8a
    move-exception v0

    move-wide/from16 v9, p4

    move/from16 v22, v11

    move-object v4, v12

    move-object/from16 v23, v13

    move-object v5, v14

    :goto_93
    monitor-exit v2
    :try_end_94
    .catchall {:try_start_80 .. :try_end_94} :catchall_95

    throw v0

    :catchall_95
    move-exception v0

    goto :goto_93
.end method

.method private scanPackageTracedLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IIJLandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanResult;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    const-wide/32 v0, 0x40000

    const-string/jumbo v2, "scanPackage"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    :try_start_9
    invoke-direct/range {p0 .. p7}, Lcom/android/server/pm/InstallPackageHelper;->scanPackageNewLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IIJLandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanResult;

    move-result-object v2
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_11

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    return-object v2

    :catchall_11
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    throw v2
.end method

.method private scanSystemPackageLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;)Landroid/util/Pair;
    .registers 42
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/parsing/pkg/ParsedPackage;",
            "II",
            "Landroid/os/UserHandle;",
            ")",
            "Landroid/util/Pair<",
            "Lcom/android/server/pm/ScanResult;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    move-object/from16 v9, p0

    move-object/from16 v8, p1

    move/from16 v7, p3

    and-int/lit8 v0, p2, 0x10

    const/16 v24, 0x0

    const/4 v15, 0x1

    if-eqz v0, :cond_f

    move v0, v15

    goto :goto_11

    :cond_f
    move/from16 v0, v24

    :goto_11
    move/from16 v25, v0

    const/4 v6, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/InstallPackageHelper;->prepareInitialScanRequest(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanRequest;

    move-result-object v5

    iget-object v6, v5, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v4, v5, Lcom/android/server/pm/ScanRequest;->mOriginalPkgSetting:Lcom/android/server/pm/PackageSetting;

    if-nez v4, :cond_2a

    move-object v0, v6

    goto :goto_2b

    :cond_2a
    move-object v0, v4

    :goto_2b
    move-object v3, v0

    if-eqz v3, :cond_30

    move v0, v15

    goto :goto_32

    :cond_30
    move/from16 v0, v24

    :goto_32
    move/from16 v26, v0

    if-eqz v26, :cond_3b

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_3f

    :cond_3b
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :goto_3f
    move-object v2, v0

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v1

    :try_start_45
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->isDeviceUpgrading()Z

    move-result v0
    :try_end_4b
    .catchall {:try_start_45 .. :try_end_4b} :catchall_42a

    move/from16 v27, v0

    if-eqz v25, :cond_8c

    if-nez v26, :cond_8c

    :try_start_51
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    if-eqz v0, :cond_8c

    const-string v0, "PackageManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Inconsistent package setting of updated system app for "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ". To recover it, enable the system app and install it as non-updated system app."

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->removeDisabledSystemPackageLPw(Ljava/lang/String;)V
    :try_end_80
    .catchall {:try_start_51 .. :try_end_80} :catchall_81

    goto :goto_8c

    :catchall_81
    move-exception v0

    move-object v15, v2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v10, v5

    move-object/from16 v23, v6

    goto/16 :goto_433

    :cond_8c
    :goto_8c
    :try_start_8c
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    if-eqz v0, :cond_98

    move v10, v15

    goto :goto_9a

    :cond_98
    move/from16 v10, v24

    :goto_9a
    move/from16 v28, v10

    sget-boolean v10, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_9e
    .catchall {:try_start_8c .. :try_end_9e} :catchall_42a

    if-eqz v10, :cond_bb

    if-eqz v28, :cond_bb

    :try_start_a2
    const-string v10, "PackageManager"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v12, "updatedPkg = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_bb
    if-eqz v25, :cond_117

    if-eqz v28, :cond_117

    new-instance v29, Lcom/android/server/pm/ScanRequest;

    iget-object v10, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v10, v0}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v12

    const/4 v13, 0x0

    iget-object v14, v5, Lcom/android/server/pm/ScanRequest;->mSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    iget-boolean v11, v5, Lcom/android/server/pm/ScanRequest;->mIsPlatformPackage:Z

    const/16 v23, 0x0

    move-object/from16 v10, v29

    move/from16 v21, v11

    move-object/from16 v11, p1

    move-object/from16 v19, v14

    move-object v14, v0

    move-object/from16 v15, v19

    move/from16 v19, p2

    move/from16 v20, p3

    move-object/from16 v22, p4

    invoke-direct/range {v10 .. v23}, Lcom/android/server/pm/ScanRequest;-><init>(Lcom/android/server/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;Ljava/lang/String;IIZLandroid/os/UserHandle;Ljava/lang/String;)V

    move-object/from16 v10, v29

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v11}, Lcom/android/server/pm/PackageManagerService;->getPlatformPackage()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v11

    const/4 v15, 0x1

    invoke-static {v8, v7, v11, v15}, Lcom/android/server/pm/ScanPackageUtils;->applyPolicy(Lcom/android/server/pm/parsing/pkg/ParsedPackage;ILcom/android/server/pm/parsing/pkg/AndroidPackage;Z)V

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    iget-object v12, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-boolean v12, v12, Lcom/android/server/pm/PackageManagerService;->mFactoryTest:Z

    const-wide/16 v13, -0x1

    invoke-static {v10, v11, v12, v13, v14}, Lcom/android/server/pm/ScanPackageUtils;->scanPackageOnlyLI(Lcom/android/server/pm/ScanRequest;Lcom/android/server/pm/PackageManagerServiceInjector;ZJ)Lcom/android/server/pm/ScanResult;

    move-result-object v11

    iget-boolean v12, v11, Lcom/android/server/pm/ScanResult;->mExistingSettingCopied:Z

    if-eqz v12, :cond_117

    iget-object v12, v11, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v12, v12, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    if-eqz v12, :cond_117

    iget-object v12, v11, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v12, v12, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v13, v11, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v12, v13}, Lcom/android/server/pm/PackageSetting;->updateFrom(Lcom/android/server/pm/PackageSetting;)V
    :try_end_117
    .catchall {:try_start_a2 .. :try_end_117} :catchall_81

    :cond_117
    :try_start_117
    monitor-exit v1
    :try_end_118
    .catchall {:try_start_117 .. :try_end_118} :catchall_42a

    if-eqz v26, :cond_12a

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12a

    move v0, v15

    goto :goto_12c

    :cond_12a
    move/from16 v0, v24

    :goto_12c
    move/from16 v16, v0

    if-eqz v26, :cond_13e

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v0

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v10

    cmp-long v0, v0, v10

    if-lez v0, :cond_13e

    move v0, v15

    goto :goto_140

    :cond_13e
    move/from16 v0, v24

    :goto_140
    move/from16 v17, v0

    if-eqz v26, :cond_14c

    iget-object v0, v5, Lcom/android/server/pm/ScanRequest;->mOldSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    iget-object v1, v5, Lcom/android/server/pm/ScanRequest;->mSharedUserSetting:Lcom/android/server/pm/SharedUserSetting;

    if-eq v0, v1, :cond_14c

    move v0, v15

    goto :goto_14e

    :cond_14c
    move/from16 v0, v24

    :goto_14e
    move/from16 v18, v0

    if-eqz v25, :cond_15c

    if-eqz v28, :cond_15c

    if-eqz v16, :cond_15c

    if-nez v17, :cond_15a

    if-eqz v18, :cond_15c

    :cond_15a
    move v0, v15

    goto :goto_15e

    :cond_15c
    move/from16 v0, v24

    :goto_15e
    move/from16 v19, v0

    const/4 v0, 0x5

    if-eqz v19, :cond_1f9

    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v1

    :try_start_168
    iget-object v10, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/android/server/utils/WatchedArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1
    :try_end_174
    .catchall {:try_start_168 .. :try_end_174} :catchall_1f6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "System package updated; name: "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, "; "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v10

    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, " --> "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v10

    invoke-virtual {v1, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, "; "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, " --> "

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    new-instance v1, Lcom/android/server/pm/FileInstallArgs;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbi()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    iget-object v12, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v1, v10, v11, v12}, Lcom/android/server/pm/FileInstallArgs;-><init>(Ljava/lang/String;[Ljava/lang/String;Lcom/android/server/pm/PackageManagerService;)V

    move-object v10, v1

    invoke-virtual {v10}, Lcom/android/server/pm/InstallArgs;->cleanUpResourcesLI()V

    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v11

    :try_start_1e6
    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v12}, Lcom/android/server/pm/Settings;->enableSystemPackageLPw(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    monitor-exit v11

    goto :goto_1f9

    :catchall_1f3
    move-exception v0

    monitor-exit v11
    :try_end_1f5
    .catchall {:try_start_1e6 .. :try_end_1f5} :catchall_1f3

    throw v0

    :catchall_1f6
    move-exception v0

    :try_start_1f7
    monitor-exit v1
    :try_end_1f8
    .catchall {:try_start_1f7 .. :try_end_1f8} :catchall_1f6

    throw v0

    :cond_1f9
    :goto_1f9
    if-eqz v25, :cond_253

    if-eqz v28, :cond_253

    if-nez v19, :cond_253

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->hideAsFinal()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    new-instance v1, Lcom/android/server/pm/PackageManagerException;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Package "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " at "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " ignored: updated version "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    if-eqz v26, :cond_236

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    goto :goto_239

    :cond_236
    const-string/jumbo v11, "unknown"

    :goto_239
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " better than this "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v0, v10}, Lcom/android/server/pm/PackageManagerException;-><init>(ILjava/lang/String;)V

    throw v1

    :cond_253
    if-eqz v25, :cond_258

    move/from16 v1, v27

    goto :goto_25c

    :cond_258
    invoke-static {v3}, Lcom/android/server/pm/PackageManagerServiceUtils;->isApkVerificationForced(Lcom/android/server/pm/PackageSetting;)Z

    move-result v1

    :goto_25c
    move/from16 v20, v1

    sget-boolean v1, Lcom/android/server/pm/PackageManagerService;->DEBUG_VERIFY:Z

    if-eqz v1, :cond_280

    if-eqz v20, :cond_280

    const-string v1, "PackageManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Force collect certificate of "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_280
    if-nez v25, :cond_28e

    if-eqz v20, :cond_28b

    invoke-direct/range {p0 .. p1}, Lcom/android/server/pm/InstallPackageHelper;->canSkipForcedPackageVerification(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v1

    if-eqz v1, :cond_28b

    goto :goto_28e

    :cond_28b
    move/from16 v14, v24

    goto :goto_28f

    :cond_28e
    :goto_28e
    move v14, v15

    :goto_28f
    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1, v8}, Lcom/android/server/pm/PackageManagerService;->getSettingsVersionForPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Lcom/android/server/pm/Settings$VersionInfo;

    move-result-object v12

    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->isPreNMR1Upgrade()Z

    move-result v1

    move-object v10, v3

    move-object/from16 v11, p1

    move/from16 v13, v20

    move v0, v15

    move v15, v1

    invoke-static/range {v10 .. v15}, Lcom/android/server/pm/ScanPackageUtils;->collectCertificatesLI(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/ParsedPackage;Lcom/android/server/pm/Settings$VersionInfo;ZZZ)V

    invoke-direct {v9, v3, v8}, Lcom/android/server/pm/InstallPackageHelper;->maybeClearProfilesForUpgradesLI(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    const/4 v1, 0x0

    if-eqz v25, :cond_403

    if-nez v28, :cond_403

    if-eqz v26, :cond_403

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v10

    if-nez v10, :cond_403

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v11

    invoke-virtual {v10, v11, v0}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v0

    if-nez v0, :cond_333

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v10

    const/16 v11, 0x8

    invoke-virtual {v0, v10, v11}, Landroid/content/pm/SigningDetails;->checkCapability(Landroid/content/pm/SigningDetails;I)Z

    move-result v0

    if-nez v0, :cond_333

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "System package signature mismatch; name: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x5

    invoke-static {v10, v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v10

    const-string/jumbo v11, "scanPackageInternalLI"

    invoke-virtual {v0, v10, v11}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v10

    :try_start_2fb
    new-instance v0, Lcom/android/server/pm/DeletePackageHelper;

    iget-object v11, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v0, v11}, Lcom/android/server/pm/DeletePackageHelper;-><init>(Lcom/android/server/pm/PackageManagerService;)V

    move-object/from16 v29, v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v30

    const/16 v31, 0x0

    const/16 v32, 0x1

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v33

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    invoke-virtual/range {v29 .. v36}, Lcom/android/server/pm/DeletePackageHelper;->deletePackageLIF(Ljava/lang/String;Landroid/os/UserHandle;Z[IILcom/android/server/pm/PackageRemovedInfo;Z)Z
    :try_end_31d
    .catchall {:try_start_2fb .. :try_end_31d} :catchall_325

    nop

    if-eqz v10, :cond_323

    invoke-virtual {v10}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_323
    goto/16 :goto_403

    :catchall_325
    move-exception v0

    move-object v11, v0

    if-eqz v10, :cond_332

    :try_start_329
    invoke-virtual {v10}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_32c
    .catchall {:try_start_329 .. :try_end_32c} :catchall_32d

    goto :goto_332

    :catchall_32d
    move-exception v0

    move-object v12, v0

    invoke-virtual {v11, v12}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_332
    :goto_332
    throw v11

    :cond_333
    if-eqz v17, :cond_3ad

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "System package enabled; name: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "; "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " --> "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getLongVersionCode()J

    move-result-wide v10

    invoke-virtual {v0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "; "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " --> "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v10, 0x5

    invoke-static {v10, v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    new-instance v0, Lcom/android/server/pm/FileInstallArgs;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPrimaryCpuAbi()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getSecondaryCpuAbi()Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/android/server/pm/InstructionSets;->getAppDexInstructionSets(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    iget-object v12, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v0, v10, v11, v12}, Lcom/android/server/pm/FileInstallArgs;-><init>(Ljava/lang/String;[Ljava/lang/String;Lcom/android/server/pm/PackageManagerService;)V

    move-object v10, v0

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v11

    :try_start_3a5
    invoke-virtual {v10}, Lcom/android/server/pm/InstallArgs;->cleanUpResourcesLI()V

    monitor-exit v11

    goto :goto_403

    :catchall_3aa
    move-exception v0

    monitor-exit v11
    :try_end_3ac
    .catchall {:try_start_3a5 .. :try_end_3ac} :catchall_3aa

    throw v0

    :cond_3ad
    const/4 v1, 0x1

    const/4 v0, 0x4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "System package disabled; name: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "; old: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " @ "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "; new: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " @ "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    move v0, v1

    goto :goto_404

    :cond_403
    :goto_403
    move v0, v1

    :goto_404
    or-int/lit8 v10, v7, 0x2

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    move-object/from16 v1, p0

    move-object v15, v2

    move-object/from16 v2, p1

    move-object/from16 v21, v3

    move/from16 v3, p2

    move-object/from16 v22, v4

    move v4, v10

    move-object v10, v5

    move-object/from16 v23, v6

    move-wide v5, v11

    move-object/from16 v7, p4

    move-object v8, v13

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/InstallPackageHelper;->scanPackageNewLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IIJLandroid/os/UserHandle;Ljava/lang/String;)Lcom/android/server/pm/ScanResult;

    move-result-object v1

    new-instance v2, Landroid/util/Pair;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :catchall_42a
    move-exception v0

    move-object v15, v2

    move-object/from16 v21, v3

    move-object/from16 v22, v4

    move-object v10, v5

    move-object/from16 v23, v6

    :goto_433
    :try_start_433
    monitor-exit v1
    :try_end_434
    .catchall {:try_start_433 .. :try_end_434} :catchall_435

    throw v0

    :catchall_435
    move-exception v0

    goto :goto_433
.end method

.method private scanSystemPackageLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_1c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Parsing: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PackageManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1c
    const-wide/32 v0, 0x40000

    const-string/jumbo v2, "parsePackage"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    :try_start_25
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerServiceInjector;->getScanningPackageParser()Lcom/android/server/pm/parsing/PackageParser2;

    move-result-object v2
    :try_end_2d
    .catchall {:try_start_25 .. :try_end_2d} :catchall_55

    const/4 v3, 0x0

    :try_start_2e
    invoke-virtual {v2, p1, p2, v3}, Lcom/android/server/pm/parsing/PackageParser2;->parsePackage(Ljava/io/File;IZ)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    move-result-object v3
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_49

    if-eqz v2, :cond_37

    :try_start_34
    invoke-virtual {v2}, Lcom/android/server/pm/parsing/PackageParser2;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_55

    :cond_37
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    nop

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isStaticSharedLibrary()Z

    move-result v0

    if-eqz v0, :cond_44

    invoke-static {v3}, Lcom/android/server/pm/PackageManagerService;->renameStaticSharedLibraryPackage(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)V

    :cond_44
    invoke-direct {p0, v3, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->addForInitLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    return-object v0

    :catchall_49
    move-exception v3

    if-eqz v2, :cond_54

    :try_start_4c
    invoke-virtual {v2}, Lcom/android/server/pm/parsing/PackageParser2;->close()V
    :try_end_4f
    .catchall {:try_start_4c .. :try_end_4f} :catchall_50

    goto :goto_54

    :catchall_50
    move-exception v4

    :try_start_51
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_54
    :goto_54
    throw v3
    :try_end_55
    .catchall {:try_start_51 .. :try_end_55} :catchall_55

    :catchall_55
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    throw v2
.end method

.method private setPackageInstalledForSystemPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;[I[IZ)V
    .registers 20

    move-object v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4

    :try_start_a
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    const/4 v5, 0x0

    if-eqz v3, :cond_1b

    const/4 v6, 0x1

    goto :goto_1c

    :cond_1b
    move v6, v5

    :goto_1c
    if-eqz v6, :cond_7c

    const/4 v7, 0x0

    sget-boolean v8, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v8, :cond_2a

    const-string v8, "PackageManager"

    const-string v9, "Propagating install state across reinstall"

    invoke-static {v8, v9}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2a
    array-length v8, v2

    move v9, v5

    :goto_2c
    if-ge v9, v8, :cond_6c

    aget v10, v2, v9

    invoke-static {v3, v10}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v11

    sget-boolean v12, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v12, :cond_5a

    const-string v12, "PackageManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "    user "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " => "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5a
    invoke-virtual {v0, v10}, Lcom/android/server/pm/PackageSetting;->getInstalled(I)Z

    move-result v12

    if-eq v11, v12, :cond_61

    const/4 v7, 0x1

    :cond_61
    invoke-virtual {v0, v11, v10}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    if-eqz v11, :cond_69

    invoke-virtual {v0, v5, v10}, Lcom/android/server/pm/PackageSetting;->setUninstallReason(II)V

    :cond_69
    add-int/lit8 v9, v9, 0x1

    goto :goto_2c

    :cond_6c
    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v8}, Lcom/android/server/pm/Settings;->writeAllUsersPackageRestrictionsLPr()V

    if-eqz v7, :cond_7c

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v8, v0}, Lcom/android/server/pm/Settings;->writeKernelMappingLPr(Lcom/android/server/pm/PackageSetting;)V

    :cond_7c
    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    sget-object v8, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->DEFAULT:Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;
    :try_end_82
    .catchall {:try_start_a .. :try_end_82} :catchall_a3

    const/4 v9, -0x1

    move-object/from16 v10, p1

    :try_start_85
    invoke-interface {v7, v10, v9, v8, v9}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onPackageInstalled(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;I)V

    array-length v7, v2

    move v8, v5

    :goto_8a
    if-ge v8, v7, :cond_9a

    aget v9, v2, v8

    if-eqz v6, :cond_97

    iget-object v11, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v11, v11, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v11, v9, v5}, Lcom/android/server/pm/Settings;->writePermissionStateForUserLPr(IZ)V

    :cond_97
    add-int/lit8 v8, v8, 0x1

    goto :goto_8a

    :cond_9a
    if-eqz p4, :cond_a1

    iget-object v5, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    :cond_a1
    monitor-exit v4

    return-void

    :catchall_a3
    move-exception v0

    move-object/from16 v10, p1

    :goto_a6
    monitor-exit v4
    :try_end_a7
    .catchall {:try_start_85 .. :try_end_a7} :catchall_a8

    throw v0

    :catchall_a8
    move-exception v0

    goto :goto_a6
.end method

.method private setPerfLock()V
    .registers 5

    const/4 v0, 0x0

    const v1, 0x2932e00

    const/16 v2, 0xa

    new-array v2, v2, [I

    fill-array-data v2, :array_1a

    if-nez v0, :cond_13

    new-instance v3, Landroid/util/BoostFramework;

    invoke-direct {v3}, Landroid/util/BoostFramework;-><init>()V

    move-object v0, v3

    :cond_13
    if-eqz v0, :cond_18

    invoke-virtual {v0, v1, v2}, Landroid/util/BoostFramework;->perfLockAcquire(I[I)I

    :cond_18
    return-void

    nop

    :array_1a
    .array-data 4
        0x40c00000    # 6.0f
        0x1
        0x40804000    # 4.0078125f
        0xfff
        0x40804100
        0xfff
        0x40800000    # 4.0f
        0xfff
        0x40800100    # 4.000122f
        0xfff
    .end array-data
.end method

.method private setUpFsVerityIfPossible(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/Installer$InstallerException;,
            Lcom/android/server/pm/PrepareFailure;,
            Ljava/io/IOException;,
            Ljava/security/DigestException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceUtils;->isApkVerityEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-static {}, Landroid/os/incremental/IncrementalManager;->getVersion()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_19

    return-void

    :cond_19
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/security/VerityUtils;->getFsveritySignatureFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/content/pm/dex/DexMetadataHelper;->buildDexMetadataPathForApk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-static {v1}, Lcom/android/internal/security/VerityUtils;->getFsveritySignatureFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_48
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_4e
    if-ge v4, v3, :cond_73

    aget-object v5, v2, v4

    invoke-static {v5}, Lcom/android/internal/security/VerityUtils;->getFsveritySignatureFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v5}, Landroid/content/pm/dex/DexMetadataHelper;->buildDexMetadataPathForApk(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_70

    nop

    invoke-static {v6}, Lcom/android/internal/security/VerityUtils;->getFsveritySignatureFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_70
    add-int/lit8 v4, v4, 0x1

    goto :goto_4e

    :cond_73
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_c8

    invoke-static {v5}, Lcom/android/internal/security/VerityUtils;->hasFsverity(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_c8

    :try_start_a8
    invoke-static {v5, v6}, Lcom/android/internal/security/VerityUtils;->setUpFsverity(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ab
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_ab} :catch_ac

    goto :goto_c8

    :catch_ac
    move-exception v3

    new-instance v7, Lcom/android/server/pm/PrepareFailure;

    const/16 v8, -0x76

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Failed to enable fs-verity: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lcom/android/server/pm/PrepareFailure;-><init>(ILjava/lang/String;)V

    throw v7

    :cond_c8
    :goto_c8
    goto :goto_7f

    :cond_c9
    return-void
.end method

.method private static updateDigest(Ljava/security/MessageDigest;Ljava/io/File;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/security/DigestInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1, p0}, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V

    const/4 v1, 0x0

    :goto_b
    :try_start_b
    invoke-virtual {v0}, Ljava/security/DigestInputStream;->read()I

    move-result v2
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_19

    move v3, v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_15

    add-int/2addr v1, v3

    goto :goto_b

    :cond_15
    invoke-virtual {v0}, Ljava/security/DigestInputStream;->close()V

    return-void

    :catchall_19
    move-exception v1

    :try_start_1a
    invoke-virtual {v0}, Ljava/security/DigestInputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_22
    throw v1
.end method

.method private updateSettingsInternalLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/ReconciledPackage;[ILcom/android/server/pm/PackageInstalledInfo;)V
    .registers 29

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    const-string/jumbo v0, "updateSettings"

    const-wide/32 v6, 0x40000

    invoke-static {v6, v7, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v5, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I

    iget-object v10, v3, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget v11, v10, Lcom/android/server/pm/InstallArgs;->mInstallReason:I

    iget-object v12, v10, Lcom/android/server/pm/InstallArgs;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget-object v13, v12, Lcom/android/server/pm/InstallSource;->installerPackageName:Ljava/lang/String;

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_41

    const-string v0, "PackageManager"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "New package installed in "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_41
    const/4 v0, 0x0

    if-eqz v8, :cond_65

    new-instance v14, Landroid/util/BoostFramework;

    invoke-direct {v14}, Landroid/util/BoostFramework;-><init>()V

    nop

    iget v15, v14, Landroid/util/BoostFramework;->board_first_api_lvl:I

    const/16 v6, 0x21

    if-ge v15, v6, :cond_5a

    iget v7, v14, Landroid/util/BoostFramework;->board_api_lvl:I

    if-ge v7, v6, :cond_5a

    const/16 v6, 0x8

    invoke-virtual {v14, v6, v0, v8, v0}, Landroid/util/BoostFramework;->perfUXEngine_events(IILjava/lang/String;I)I

    goto :goto_65

    :cond_5a
    const/16 v6, 0x10a3

    const/4 v7, 0x2

    new-array v15, v7, [I

    fill-array-data v15, :array_3d0

    invoke-virtual {v14, v6, v8, v7, v15}, Landroid/util/BoostFramework;->perfEvent(ILjava/lang/String;I[I)V

    :cond_65
    :goto_65
    iget-object v6, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v6

    :try_start_6a
    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v7, v8}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v7

    iget-object v14, v10, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v14}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v14
    :try_end_78
    .catchall {:try_start_6a .. :try_end_78} :catchall_3c6

    if-eqz v7, :cond_396

    :try_start_7a
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v16
    :try_end_7e
    .catchall {:try_start_7a .. :try_end_7e} :catchall_38f

    if-eqz v16, :cond_14b

    :try_start_80
    sget-boolean v16, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z
    :try_end_82
    .catchall {:try_start_80 .. :try_end_82} :catchall_142

    if-eqz v16, :cond_a7

    :try_start_84
    const-string v0, "PackageManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_8b
    .catchall {:try_start_84 .. :try_end_8b} :catchall_9f

    move-object/from16 v18, v12

    :try_start_8d
    const-string v12, "Implicitly enabling system package on upgrade: "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9e
    .catchall {:try_start_8d .. :try_end_9e} :catchall_d3

    goto :goto_a9

    :catchall_9f
    move-exception v0

    move-object/from16 v18, v12

    move-object v7, v2

    move-object/from16 v21, v8

    goto/16 :goto_3cc

    :cond_a7
    move-object/from16 v18, v12

    :goto_a9
    :try_start_a9
    iget-object v0, v5, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I
    :try_end_ab
    .catchall {:try_start_a9 .. :try_end_ab} :catchall_13b

    if-eqz v0, :cond_d9

    :try_start_ad
    iget-object v0, v5, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I

    array-length v12, v0

    const/4 v15, 0x0

    :goto_b1
    if-ge v15, v12, :cond_d9

    aget v19, v0, v15

    move/from16 v20, v19

    move-object/from16 v19, v0

    const/4 v0, -0x1

    if-eq v14, v0, :cond_c4

    move/from16 v0, v20

    if-ne v14, v0, :cond_c1

    goto :goto_c6

    :cond_c1
    move/from16 v20, v12

    goto :goto_cc

    :cond_c4
    move/from16 v0, v20

    :goto_c6
    move/from16 v20, v12

    const/4 v12, 0x0

    invoke-virtual {v7, v12, v0, v13}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V
    :try_end_cc
    .catchall {:try_start_ad .. :try_end_cc} :catchall_d3

    :goto_cc
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v19

    move/from16 v12, v20

    goto :goto_b1

    :catchall_d3
    move-exception v0

    move-object v7, v2

    move-object/from16 v21, v8

    goto/16 :goto_3cc

    :cond_d9
    if-eqz v4, :cond_12b

    if-eqz v9, :cond_12b

    :try_start_dd
    array-length v0, v4

    const/4 v12, 0x0

    :goto_df
    if-ge v12, v0, :cond_128

    aget v15, v4, v12

    invoke-static {v9, v15}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v19

    move/from16 v20, v19

    sget-boolean v19, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v19, :cond_116

    move/from16 v19, v0

    const-string v0, "PackageManager"
    :try_end_f1
    .catchall {:try_start_dd .. :try_end_f1} :catchall_13b

    move-object/from16 v21, v8

    :try_start_f3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "    user "

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v8, " => "

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v8, v20

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11c

    :cond_116
    move/from16 v19, v0

    move-object/from16 v21, v8

    move/from16 v8, v20

    :goto_11c
    invoke-virtual {v7, v8, v15}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v2, p1

    move/from16 v0, v19

    move-object/from16 v8, v21

    goto :goto_df

    :cond_128
    move-object/from16 v21, v8

    goto :goto_12d

    :cond_12b
    move-object/from16 v21, v8

    :goto_12d
    if-eqz v4, :cond_14f

    array-length v0, v4

    const/4 v2, 0x0

    :goto_131
    if-ge v2, v0, :cond_14f

    aget v8, v4, v2

    invoke-virtual {v7, v8}, Lcom/android/server/pm/PackageSetting;->resetOverrideComponentLabelIcon(I)V
    :try_end_138
    .catchall {:try_start_f3 .. :try_end_138} :catchall_1cc

    add-int/lit8 v2, v2, 0x1

    goto :goto_131

    :catchall_13b
    move-exception v0

    move-object/from16 v7, p1

    move-object/from16 v21, v8

    goto/16 :goto_3cc

    :catchall_142
    move-exception v0

    move-object/from16 v18, v12

    move-object/from16 v7, p1

    move-object/from16 v21, v8

    goto/16 :goto_3cc

    :cond_14b
    move-object/from16 v21, v8

    move-object/from16 v18, v12

    :cond_14f
    :try_start_14f
    invoke-virtual {v7}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->getUsesLibraryInfos()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_15b
    .catchall {:try_start_14f .. :try_end_15b} :catchall_38b

    if-nez v0, :cond_1d1

    :try_start_15d
    invoke-virtual {v7}, Lcom/android/server/pm/PackageSetting;->getPkgState()Lcom/android/server/pm/pkg/PackageStateUnserialized;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/pm/pkg/PackageStateUnserialized;->getUsesLibraryInfos()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_169
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/SharedLibraryInfo;

    invoke-static {}, Lcom/android/server/pm/UserManagerService;->getInstance()Lcom/android/server/pm/UserManagerService;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v8

    array-length v12, v8

    const/4 v15, 0x0

    :goto_17f
    if-ge v15, v12, :cond_1c7

    aget v19, v8, v15

    move/from16 v20, v19

    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->isDynamic()Z

    move-result v19

    if-nez v19, :cond_194

    move-object/from16 v19, v0

    move-object/from16 v23, v2

    move-object/from16 v22, v8

    move/from16 v20, v12

    goto :goto_1bc

    :cond_194
    move-object/from16 v19, v0

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    move-object/from16 v22, v8

    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v0

    if-nez v0, :cond_1ab

    move-object/from16 v23, v2

    move/from16 v20, v12

    goto :goto_1bc

    :cond_1ab
    invoke-virtual {v2}, Landroid/content/pm/SharedLibraryInfo;->getName()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v23, v2

    move/from16 v2, v20

    move/from16 v20, v12

    invoke-virtual {v0, v2}, Lcom/android/server/pm/PackageSetting;->getOverlayPaths(I)Landroid/content/pm/overlay/OverlayPaths;

    move-result-object v12

    invoke-virtual {v7, v8, v12, v2}, Lcom/android/server/pm/PackageSetting;->setOverlayPathsForLibrary(Ljava/lang/String;Landroid/content/pm/overlay/OverlayPaths;I)Z

    :goto_1bc
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v19

    move/from16 v12, v20

    move-object/from16 v8, v22

    move-object/from16 v2, v23

    goto :goto_17f

    :cond_1c7
    move-object/from16 v19, v0

    move-object/from16 v23, v2

    goto :goto_169

    :catchall_1cc
    move-exception v0

    move-object/from16 v7, p1

    goto/16 :goto_3cc

    :cond_1d1
    const/4 v0, -0x1

    if-eq v14, v0, :cond_1dd

    const/4 v0, 0x1

    invoke-virtual {v7, v0, v14}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0, v14, v13}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    goto :goto_21c

    :cond_1dd
    if-eqz v4, :cond_21c

    array-length v0, v4

    const/4 v12, 0x0

    :goto_1e1
    if-ge v12, v0, :cond_21c

    aget v2, v4, v12

    invoke-static {v9, v2}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v8

    iget-object v15, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    move/from16 v19, v0

    const-string/jumbo v0, "no_install_apps"

    invoke-virtual {v15, v2, v0}, Lcom/android/server/pm/PackageManagerService;->isUserRestricted(ILjava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_204

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string/jumbo v15, "no_debugging_features"

    invoke-virtual {v0, v2, v15}, Lcom/android/server/pm/PackageManagerService;->isUserRestricted(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_202

    goto :goto_204

    :cond_202
    const/4 v0, 0x0

    goto :goto_205

    :cond_204
    :goto_204
    const/4 v0, 0x1

    :goto_205
    if-nez v8, :cond_20f

    if-nez v0, :cond_20a

    goto :goto_20f

    :cond_20a
    const/4 v15, 0x0

    invoke-virtual {v7, v15, v2}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    goto :goto_217

    :cond_20f
    :goto_20f
    const/4 v15, 0x1

    invoke-virtual {v7, v15, v2}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    const/4 v15, 0x0

    invoke-virtual {v7, v15, v2, v13}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V
    :try_end_217
    .catchall {:try_start_15d .. :try_end_217} :catchall_1cc

    :goto_217
    add-int/lit8 v12, v12, 0x1

    move/from16 v0, v19

    goto :goto_1e1

    :cond_21c
    :goto_21c
    :try_start_21c
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageSetting;->getInstallSource()Lcom/android/server/pm/InstallSource;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->addInstallerPackageNames(Lcom/android/server/pm/InstallSource;)V

    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iget-object v2, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;
    :try_end_22e
    .catchall {:try_start_21c .. :try_end_22e} :catchall_38b

    if-eqz v2, :cond_26b

    :try_start_230
    iget-object v2, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageRemovedInfo;->mInstallReasons:Landroid/util/SparseArray;

    if-eqz v2, :cond_26b

    iget-object v2, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageRemovedInfo;->mInstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v8, 0x0

    :goto_23f
    if-ge v8, v2, :cond_269

    iget-object v12, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v12, v12, Lcom/android/server/pm/PackageRemovedInfo;->mInstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v12, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v12

    iget-object v15, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v15, v15, Lcom/android/server/pm/PackageRemovedInfo;->mInstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v15, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    invoke-virtual {v7, v15, v12}, Lcom/android/server/pm/PackageSetting;->setInstallReason(II)V

    move/from16 v19, v2

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_263
    .catchall {:try_start_230 .. :try_end_263} :catchall_1cc

    nop

    add-int/lit8 v8, v8, 0x1

    move/from16 v2, v19

    goto :goto_23f

    :cond_269
    move/from16 v19, v2

    :cond_26b
    :try_start_26b
    iget-object v2, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;
    :try_end_26d
    .catchall {:try_start_26b .. :try_end_26d} :catchall_38b

    if-eqz v2, :cond_29c

    :try_start_26f
    iget-object v2, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageRemovedInfo;->mUninstallReasons:Landroid/util/SparseArray;

    if-eqz v2, :cond_29c

    const/4 v2, 0x0

    :goto_276
    iget-object v8, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v8, v8, Lcom/android/server/pm/PackageRemovedInfo;->mUninstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v2, v8, :cond_29c

    iget-object v8, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v8, v8, Lcom/android/server/pm/PackageRemovedInfo;->mUninstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v8, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v8

    iget-object v12, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v12, v12, Lcom/android/server/pm/PackageRemovedInfo;->mUninstallReasons:Landroid/util/SparseArray;

    invoke-virtual {v12, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-virtual {v7, v12, v8}, Lcom/android/server/pm/PackageSetting;->setUninstallReason(II)V
    :try_end_299
    .catchall {:try_start_26f .. :try_end_299} :catchall_1cc

    add-int/lit8 v2, v2, 0x1

    goto :goto_276

    :cond_29c
    :try_start_29c
    iget-object v2, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v2
    :try_end_2a4
    .catchall {:try_start_29c .. :try_end_2a4} :catchall_38b

    const/4 v8, -0x1

    if-ne v14, v8, :cond_2c5

    :try_start_2a7
    array-length v8, v2

    const/4 v12, 0x0

    :goto_2a9
    if-ge v12, v8, :cond_2d2

    aget v15, v2, v12

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2c0

    invoke-virtual {v7, v15}, Lcom/android/server/pm/PackageSetting;->getInstalled(I)Z

    move-result v4

    if-eqz v4, :cond_2c0

    invoke-virtual {v7, v11, v15}, Lcom/android/server/pm/PackageSetting;->setInstallReason(II)V
    :try_end_2c0
    .catchall {:try_start_2a7 .. :try_end_2c0} :catchall_1cc

    :cond_2c0
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v4, p3

    goto :goto_2a9

    :cond_2c5
    :try_start_2c5
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2cd
    .catchall {:try_start_2c5 .. :try_end_2cd} :catchall_38b

    if-nez v4, :cond_2d2

    :try_start_2cf
    invoke-virtual {v7, v11, v14}, Lcom/android/server/pm/PackageSetting;->setInstallReason(II)V
    :try_end_2d2
    .catchall {:try_start_2cf .. :try_end_2d2} :catchall_1cc

    :cond_2d2
    :try_start_2d2
    invoke-virtual {v7}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v8
    :try_end_2da
    .catchall {:try_start_2d2 .. :try_end_2da} :catchall_38b

    if-eqz v8, :cond_2f1

    :try_start_2dc
    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mIncrementalManager:Landroid/os/incremental/IncrementalManager;

    if-eqz v8, :cond_2f1

    new-instance v12, Lcom/android/server/pm/IncrementalProgressListener;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v17, v0

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-direct {v12, v15, v0}, Lcom/android/server/pm/IncrementalProgressListener;-><init>(Ljava/lang/String;Lcom/android/server/pm/PackageManagerService;)V

    invoke-virtual {v8, v4, v12}, Landroid/os/incremental/IncrementalManager;->registerLoadingProgressCallback(Ljava/lang/String;Landroid/content/pm/IPackageLoadingProgressCallback;)Z
    :try_end_2f0
    .catchall {:try_start_2dc .. :try_end_2f0} :catchall_1cc

    goto :goto_2f3

    :cond_2f1
    move-object/from16 v17, v0

    :goto_2f3
    :try_start_2f3
    array-length v0, v2
    :try_end_2f4
    .catchall {:try_start_2f3 .. :try_end_2f4} :catchall_38b

    const/4 v12, 0x0

    :goto_2f5
    if-ge v12, v0, :cond_308

    :try_start_2f7
    aget v8, v2, v12

    invoke-virtual {v7, v8}, Lcom/android/server/pm/PackageSetting;->getInstalled(I)Z

    move-result v15

    if-eqz v15, :cond_304

    const/4 v15, 0x0

    invoke-virtual {v7, v15, v8}, Lcom/android/server/pm/PackageSetting;->setUninstallReason(II)V
    :try_end_303
    .catchall {:try_start_2f7 .. :try_end_303} :catchall_1cc

    goto :goto_305

    :cond_304
    const/4 v15, 0x0

    :goto_305
    add-int/lit8 v12, v12, 0x1

    goto :goto_2f5

    :cond_308
    const/4 v15, 0x0

    :try_start_309
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v7}, Lcom/android/server/pm/Settings;->writeKernelMappingLPr(Lcom/android/server/pm/PackageSetting;)V

    new-instance v0, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;

    invoke-direct {v0}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;-><init>()V

    iget v8, v10, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I
    :try_end_317
    .catchall {:try_start_309 .. :try_end_317} :catchall_38b

    and-int/lit16 v8, v8, 0x100

    if-eqz v8, :cond_31d

    const/4 v12, 0x1

    goto :goto_31e

    :cond_31d
    move v12, v15

    :goto_31e
    move v8, v12

    if-eqz v8, :cond_334

    :try_start_321
    iget-object v12, v10, Lcom/android/server/pm/InstallArgs;->mInstallGrantPermissions:[Ljava/lang/String;

    if-eqz v12, :cond_32c

    iget-object v12, v10, Lcom/android/server/pm/InstallArgs;->mInstallGrantPermissions:[Ljava/lang/String;

    invoke-static {v12}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    goto :goto_330

    :cond_32c
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/List;

    move-result-object v12

    :goto_330
    nop

    invoke-virtual {v0, v12}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;->setGrantedPermissions(Ljava/util/List;)V
    :try_end_334
    .catchall {:try_start_321 .. :try_end_334} :catchall_1cc

    :cond_334
    :try_start_334
    iget v12, v10, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I
    :try_end_336
    .catchall {:try_start_334 .. :try_end_336} :catchall_38b

    const/high16 v16, 0x400000

    and-int v12, v12, v16

    if-eqz v12, :cond_33d

    const/4 v15, 0x1

    :cond_33d
    move v12, v15

    if-eqz v12, :cond_345

    :try_start_340
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/List;

    move-result-object v15
    :try_end_344
    .catchall {:try_start_340 .. :try_end_344} :catchall_1cc

    goto :goto_347

    :cond_345
    :try_start_345
    iget-object v15, v10, Lcom/android/server/pm/InstallArgs;->mAllowlistedRestrictedPermissions:Ljava/util/List;
    :try_end_347
    .catchall {:try_start_345 .. :try_end_347} :catchall_38b

    :goto_347
    nop

    if-eqz v15, :cond_34d

    :try_start_34a
    invoke-virtual {v0, v15}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;->setAllowlistedRestrictedPermissions(Ljava/util/List;)V
    :try_end_34d
    .catchall {:try_start_34a .. :try_end_34d} :catchall_1cc

    :cond_34d
    move-object/from16 v16, v2

    :try_start_34f
    iget v2, v10, Lcom/android/server/pm/InstallArgs;->mAutoRevokePermissionsMode:I

    invoke-virtual {v0, v2}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;->setAutoRevokePermissionsMode(I)V

    move/from16 v19, v2

    iget-object v2, v3, Lcom/android/server/pm/ReconciledPackage;->mScanResult:Lcom/android/server/pm/ScanResult;

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    move-object/from16 v20, v4

    iget v4, v2, Lcom/android/server/pm/ScanResult;->mPreviousAppId:I

    move-object/from16 v22, v2

    invoke-virtual {v0}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;->build()Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;

    move-result-object v2
    :try_end_366
    .catchall {:try_start_34f .. :try_end_366} :catchall_38b

    move-object/from16 v23, v7

    move-object/from16 v7, p1

    :try_start_36a
    invoke-interface {v3, v7, v4, v2, v14}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onPackageInstalled(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;I)V

    iget v2, v10, Lcom/android/server/pm/InstallArgs;->mPackageSource:I
    :try_end_36f
    .catchall {:try_start_36a .. :try_end_36f} :catchall_389

    const/4 v3, 0x3

    if-eq v2, v3, :cond_37b

    :try_start_372
    iget v2, v10, Lcom/android/server/pm/InstallArgs;->mPackageSource:I
    :try_end_374
    .catchall {:try_start_372 .. :try_end_374} :catchall_3ce

    const/4 v3, 0x4

    if-ne v2, v3, :cond_378

    goto :goto_37b

    :cond_378
    move-object/from16 v3, v21

    goto :goto_39c

    :cond_37b
    :goto_37b
    :try_start_37b
    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v2
    :try_end_37f
    .catchall {:try_start_37b .. :try_end_37f} :catchall_389

    move-object/from16 v3, v21

    :try_start_381
    invoke-direct {v1, v3, v2}, Lcom/android/server/pm/InstallPackageHelper;->enableRestrictedSettings(Ljava/lang/String;I)V
    :try_end_384
    .catchall {:try_start_381 .. :try_end_384} :catchall_385

    goto :goto_39c

    :catchall_385
    move-exception v0

    move-object/from16 v21, v3

    goto :goto_3cc

    :catchall_389
    move-exception v0

    goto :goto_38e

    :catchall_38b
    move-exception v0

    move-object/from16 v7, p1

    :goto_38e
    goto :goto_3cc

    :catchall_38f
    move-exception v0

    move-object v7, v2

    move-object/from16 v18, v12

    move-object/from16 v21, v8

    goto :goto_3cc

    :cond_396
    move-object/from16 v23, v7

    move-object v3, v8

    move-object/from16 v18, v12

    move-object v7, v2

    :goto_39c
    :try_start_39c
    iput-object v3, v5, Lcom/android/server/pm/PackageInstalledInfo;->mName:Ljava/lang/String;

    invoke-interface/range {p1 .. p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v0

    iput v0, v5, Lcom/android/server/pm/PackageInstalledInfo;->mUid:I

    iput-object v7, v5, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    const/4 v0, 0x1

    invoke-virtual {v5, v0}, Lcom/android/server/pm/PackageInstalledInfo;->setReturnCode(I)V

    const-string/jumbo v0, "writeSettings"
    :try_end_3ad
    .catchall {:try_start_39c .. :try_end_3ad} :catchall_3c2

    move-object/from16 v21, v3

    const-wide/32 v2, 0x40000

    :try_start_3b2
    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v6
    :try_end_3be
    .catchall {:try_start_3b2 .. :try_end_3be} :catchall_3ce

    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    return-void

    :catchall_3c2
    move-exception v0

    move-object/from16 v21, v3

    goto :goto_3cc

    :catchall_3c6
    move-exception v0

    move-object v7, v2

    move-object/from16 v21, v8

    move-object/from16 v18, v12

    :goto_3cc
    :try_start_3cc
    monitor-exit v6
    :try_end_3cd
    .catchall {:try_start_3cc .. :try_end_3cd} :catchall_3ce

    throw v0

    :catchall_3ce
    move-exception v0

    goto :goto_3cc

    :array_3d0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private updateSettingsLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/ReconciledPackage;[ILcom/android/server/pm/PackageInstalledInfo;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->updateSettingsInternalLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/ReconciledPackage;[ILcom/android/server/pm/PackageInstalledInfo;)V

    return-void
.end method

.method private verifyPackageUpdateLPr(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z
    .registers 10

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getFlags()I

    move-result v0

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    const-string v3, " to "

    const-string v4, "Unable to update from "

    const-string v5, "PackageManager"

    if-nez v0, :cond_3a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": old package not in system partition"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_3a
    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_73

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {p2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": old package still exists"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_73
    return v1
.end method

.method private verifyReplacingVersionCodeForApex(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfoLite;",
            "JI)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p1, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mApexManager:Lcom/android/server/pm/ApexManager;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/android/server/pm/ApexManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    const-string v3, "PackageManager"

    if-nez v1, :cond_2e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempting to install new APEX package "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v3, -0x17

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    return-object v3

    :cond_2e
    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v4

    const-wide/16 v6, -0x1

    cmp-long v6, p2, v6

    if-eqz v6, :cond_71

    cmp-long v6, v4, p2

    if-eqz v6, :cond_71

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Installed version of APEX package "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " does not match required. Active version: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " required: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v3, -0x79

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    return-object v3

    :cond_71
    iget-object v6, v1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_7b

    move v6, v2

    goto :goto_7c

    :cond_7b
    const/4 v6, 0x0

    :goto_7c
    invoke-virtual {p1}, Landroid/content/pm/PackageInfoLite;->getLongVersionCode()J

    move-result-wide v7

    invoke-static {p4, v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->isDowngradePermitted(IZ)Z

    move-result v9

    if-nez v9, :cond_bf

    cmp-long v9, v7, v4

    if-gez v9, :cond_bf

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Downgrade of APEX package "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " is not allowed. Active version: "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v9, " attempted: "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v3, -0x19

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    return-object v3

    :cond_bf
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method public checkExistingBetterPackages(Landroid/util/ArrayMap;Ljava/util/List;II)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_a2

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v2, v1}, Lcom/android/server/utils/WatchedArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    goto/16 :goto_9e

    :cond_19
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    const/4 v3, 0x5

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Expected better "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " but never showed up; reverting to system"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v3, v2, p3, p4}, Lcom/android/server/pm/PackageManagerService;->getSystemPackageRescanFlagsAndReparseFlags(Ljava/io/File;II)Landroid/util/Pair;

    move-result-object v3

    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const-string v6, "PackageManager"

    if-nez v4, :cond_6d

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Ignoring unexpected fallback path "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9e

    :cond_6d
    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v7, v1}, Lcom/android/server/pm/Settings;->enableSystemPackageLPw(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    const/4 v7, 0x0

    :try_start_75
    invoke-virtual {p0, v2, v5, v4, v7}, Lcom/android/server/pm/InstallPackageHelper;->scanSystemPackageTracedLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v7

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isStub()Z

    move-result v8

    if-eqz v8, :cond_82

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_82
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_75 .. :try_end_82} :catch_83

    :cond_82
    goto :goto_9e

    :catch_83
    move-exception v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to parse original system package: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_9e
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_a2
    return-void
.end method

.method public cleanupDisabledPackageSettings(Ljava/util/List;[II)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[II)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_6
    if-ltz v0, :cond_aa

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v3, v2}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4, v2}, Lcom/android/server/pm/Settings;->removeDisabledSystemPackageLPw(Ljava/lang/String;)V

    const-string v4, "Updated system package "

    if-nez v3, :cond_3b

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " no longer exists; removing its data"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_84

    :cond_3b
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " no longer exists; rescanning package on data"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v5, v3, v1}, Lcom/android/server/pm/RemovePackageHelper;->removePackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Z)V

    :try_start_57
    new-instance v5, Ljava/io/File;

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual {p0, v5, v6, p3, v7}, Lcom/android/server/pm/InstallPackageHelper;->scanSystemPackageTracedLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    :try_end_65
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_57 .. :try_end_65} :catch_67

    nop

    goto :goto_84

    :catch_67
    move-exception v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to parse updated, ex-system package: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PackageManager"

    invoke-static {v7, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_84
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v5, v2}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    if-eqz v5, :cond_a2

    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v6, v2}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_a2

    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v7, v5

    move-object v8, p2

    invoke-virtual/range {v6 .. v11}, Lcom/android/server/pm/RemovePackageHelper;->removePackageDataLIF(Lcom/android/server/pm/PackageSetting;[ILcom/android/server/pm/PackageRemovedInfo;IZ)V

    :cond_a2
    const/4 v6, 0x5

    invoke-static {v6, v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_6

    :cond_aa
    return-void
.end method

.method public commitReconciledScanResultLocked(Lcom/android/server/pm/ReconciledPackage;[I)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    .registers 29

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    iget-object v11, v10, Lcom/android/server/pm/ReconciledPackage;->mScanResult:Lcom/android/server/pm/ScanResult;

    iget-object v12, v11, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v13, v12, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v13}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getSdkVersion()I

    move-result v0

    invoke-interface {v13, v0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setVersionCode(I)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setVersionCodeMajor(I)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    :cond_24
    iget-object v14, v12, Lcom/android/server/pm/ScanRequest;->mOldPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget v15, v12, Lcom/android/server/pm/ScanRequest;->mParseFlags:I

    iget v8, v12, Lcom/android/server/pm/ScanRequest;->mScanFlags:I

    iget-object v7, v12, Lcom/android/server/pm/ScanRequest;->mOldPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v6, v12, Lcom/android/server/pm/ScanRequest;->mOriginalPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v5, v12, Lcom/android/server/pm/ScanRequest;->mUser:Landroid/os/UserHandle;

    iget-object v4, v12, Lcom/android/server/pm/ScanRequest;->mRealPkgName:Ljava/lang/String;

    iget-object v3, v11, Lcom/android/server/pm/ScanResult;->mChangedAbiCodePath:Ljava/util/List;

    iget-object v0, v12, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    if-eqz v0, :cond_77

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v2, v12, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v0

    iget-object v2, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    iget-object v1, v11, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v2, v1}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v1

    if-eqz v0, :cond_75

    if-eq v0, v1, :cond_75

    iget-object v2, v12, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/SharedUserSetting;->removePackage(Lcom/android/server/pm/PackageSetting;)Z

    iget-object v2, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    move-object/from16 v17, v1

    const/4 v1, 0x0

    invoke-virtual {v2, v0, v1}, Lcom/android/server/pm/Settings;->checkAndPruneSharedUserLPw(Lcom/android/server/pm/SharedUserSetting;Z)Z

    move-result v2

    if-eqz v2, :cond_77

    iget-object v2, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    if-eqz v2, :cond_77

    iget-object v2, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    if-eqz v2, :cond_77

    iget-object v2, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v2, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget v1, v0, Lcom/android/server/pm/SharedUserSetting;->mAppId:I

    iput v1, v2, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedAppId:I

    goto :goto_77

    :cond_75
    move-object/from16 v17, v1

    :cond_77
    :goto_77
    iget-boolean v0, v11, Lcom/android/server/pm/ScanResult;->mExistingSettingCopied:Z

    if-eqz v0, :cond_84

    iget-object v0, v12, Lcom/android/server/pm/ScanRequest;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v1, v11, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/PackageSetting;->updateFrom(Lcom/android/server/pm/PackageSetting;)V

    move-object v2, v0

    goto :goto_b4

    :cond_84
    iget-object v0, v11, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    if-eqz v6, :cond_a5

    iget-object v1, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-static {v13}, Lcom/android/server/pm/parsing/pkg/AndroidPackageUtils;->getRealPackageOrNull(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v17, v0

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/android/server/pm/Settings;->addRenamedPackageLPw(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mTransferredPackages:Landroid/util/ArraySet;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    :cond_a5
    move-object/from16 v17, v0

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {v13}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Settings;->removeRenamedPackageLPw(Ljava/lang/String;)V

    :goto_b2
    move-object/from16 v2, v17

    :goto_b4
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v2}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v1

    if-eqz v1, :cond_db

    invoke-virtual {v1, v2}, Lcom/android/server/pm/SharedUserSetting;->addPackage(Lcom/android/server/pm/PackageSetting;)V

    invoke-interface {v13}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isLeavingSharedUid()Z

    move-result v0

    if-eqz v0, :cond_db

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/android/server/pm/SharedUidMigration;->applyStrategy(I)Z

    move-result v0

    if-eqz v0, :cond_db

    invoke-virtual {v1}, Lcom/android/server/pm/SharedUserSetting;->isSingleUser()Z

    move-result v0

    if-eqz v0, :cond_db

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v1}, Lcom/android/server/pm/Settings;->convertSharedUserSettingsLPw(Lcom/android/server/pm/SharedUserSetting;)V

    :cond_db
    iget-object v0, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    move-object/from16 v17, v6

    const/4 v6, 0x1

    if-eqz v0, :cond_eb

    iget-object v0, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget-boolean v0, v0, Lcom/android/server/pm/InstallArgs;->mForceQueryableOverride:Z

    if-eqz v0, :cond_eb

    invoke-virtual {v2, v6}, Lcom/android/server/pm/PackageSetting;->setForceQueryableOverride(Z)Lcom/android/server/pm/PackageSetting;

    :cond_eb
    iget-object v0, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    if-eqz v0, :cond_115

    iget-object v0, v10, Lcom/android/server/pm/ReconciledPackage;->mInstallArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v0, v0, Lcom/android/server/pm/InstallArgs;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget-object v6, v0, Lcom/android/server/pm/InstallSource;->initiatingPackageName:Ljava/lang/String;

    if-eqz v6, :cond_10f

    iget-object v6, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    move-object/from16 v25, v11

    iget-object v11, v0, Lcom/android/server/pm/InstallSource;->initiatingPackageName:Ljava/lang/String;

    invoke-virtual {v6, v11}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v6

    if-eqz v6, :cond_111

    nop

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getSignatures()Lcom/android/server/pm/PackageSignatures;

    move-result-object v11

    invoke-virtual {v0, v11}, Lcom/android/server/pm/InstallSource;->setInitiatingPackageSignatures(Lcom/android/server/pm/PackageSignatures;)Lcom/android/server/pm/InstallSource;

    move-result-object v0

    goto :goto_111

    :cond_10f
    move-object/from16 v25, v11

    :cond_111
    :goto_111
    invoke-virtual {v2, v0}, Lcom/android/server/pm/PackageSetting;->setInstallSource(Lcom/android/server/pm/InstallSource;)Lcom/android/server/pm/PackageSetting;

    goto :goto_117

    :cond_115
    move-object/from16 v25, v11

    :goto_117
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v0

    invoke-interface {v13, v0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->setUid(I)Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v13}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->hideAsFinal()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v11

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v2, v7}, Lcom/android/server/pm/Settings;->writeUserRestrictionsLPw(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;)V

    if-eqz v4, :cond_136

    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mTransferredPackages:Landroid/util/ArraySet;

    invoke-interface {v11}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_136
    iget-object v0, v10, Lcom/android/server/pm/ReconciledPackage;->mCollectedSharedLibraryInfos:Ljava/util/ArrayList;

    if-nez v0, :cond_142

    if-eqz v7, :cond_157

    invoke-virtual {v7}, Lcom/android/server/pm/PackageSetting;->getUsesLibraryInfos()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_157

    :cond_142
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    const/16 v21, 0x0

    const/16 v22, 0x0

    iget-object v6, v10, Lcom/android/server/pm/ReconciledPackage;->mCollectedSharedLibraryInfos:Ljava/util/ArrayList;

    move-object/from16 v18, v0

    move-object/from16 v19, v11

    move-object/from16 v20, v2

    move-object/from16 v23, v6

    move-object/from16 v24, p2

    invoke-virtual/range {v18 .. v24}, Lcom/android/server/pm/SharedLibrariesImpl;->executeSharedLibrariesUpdateLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Ljava/util/ArrayList;[I)V

    :cond_157
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0}, Lcom/android/server/pm/Settings;->getKeySetManagerService()Lcom/android/server/pm/KeySetManagerService;

    move-result-object v6

    iget-boolean v0, v10, Lcom/android/server/pm/ReconciledPackage;->mRemoveAppKeySetData:Z

    if-eqz v0, :cond_16a

    invoke-interface {v11}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/android/server/pm/KeySetManagerService;->removeAppKeySetDataLPw(Ljava/lang/String;)V

    :cond_16a
    iget-boolean v0, v10, Lcom/android/server/pm/ReconciledPackage;->mSharedUserSignaturesChanged:Z

    if-eqz v0, :cond_17b

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, v1, Lcom/android/server/pm/SharedUserSetting;->signaturesChanged:Ljava/lang/Boolean;

    iget-object v0, v1, Lcom/android/server/pm/SharedUserSetting;->signatures:Lcom/android/server/pm/PackageSignatures;

    move-object/from16 v18, v1

    iget-object v1, v10, Lcom/android/server/pm/ReconciledPackage;->mSigningDetails:Landroid/content/pm/SigningDetails;

    iput-object v1, v0, Lcom/android/server/pm/PackageSignatures;->mSigningDetails:Landroid/content/pm/SigningDetails;

    goto :goto_17d

    :cond_17b
    move-object/from16 v18, v1

    :goto_17d
    iget-object v0, v10, Lcom/android/server/pm/ReconciledPackage;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v2, v0}, Lcom/android/server/pm/PackageSetting;->setSigningDetails(Landroid/content/pm/SigningDetails;)Lcom/android/server/pm/PackageSetting;

    if-eqz v3, :cond_1bf

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1bf

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    move v1, v0

    :goto_191
    if-ltz v1, :cond_1ba

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v19, v2

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    :try_start_19c
    iget-object v0, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInstaller:Lcom/android/server/pm/Installer;

    invoke-static {}, Lcom/android/server/pm/InstructionSets;->getPreferredInstructionSet()Ljava/lang/String;

    move-result-object v20
    :try_end_1a4
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_19c .. :try_end_1a4} :catch_1b0

    move-object/from16 v21, v3

    :try_start_1a6
    invoke-static/range {v20 .. v20}, Lcom/android/server/pm/InstructionSets;->getDexCodeInstructionSet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/android/server/pm/Installer;->rmdex(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1ad
    .catch Lcom/android/server/pm/Installer$InstallerException; {:try_start_1a6 .. :try_end_1ad} :catch_1ae

    goto :goto_1b3

    :catch_1ae
    move-exception v0

    goto :goto_1b3

    :catch_1b0
    move-exception v0

    move-object/from16 v21, v3

    :goto_1b3
    add-int/lit8 v1, v1, -0x1

    move-object/from16 v2, v19

    move-object/from16 v3, v21

    goto :goto_191

    :cond_1ba
    move-object/from16 v19, v2

    move-object/from16 v21, v3

    goto :goto_1c3

    :cond_1bf
    move-object/from16 v19, v2

    move-object/from16 v21, v3

    :goto_1c3
    if-nez v5, :cond_1c7

    const/4 v0, 0x0

    goto :goto_1cb

    :cond_1c7
    invoke-virtual {v5}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    :goto_1cb
    const/high16 v1, -0x80000000

    and-int/2addr v1, v15

    if-eqz v1, :cond_1d3

    const/16 v16, 0x1

    goto :goto_1d5

    :cond_1d3
    const/16 v16, 0x0

    :goto_1d5
    move-object/from16 v1, p0

    move-object/from16 v3, v19

    move-object v2, v11

    move-object/from16 v20, v3

    move-object/from16 v19, v21

    move-object v3, v14

    move-object/from16 v21, v4

    move-object/from16 v4, v20

    move-object/from16 v22, v5

    move-object v5, v7

    move-object/from16 v23, v6

    move v6, v8

    move-object/from16 v24, v7

    move/from16 v7, v16

    move/from16 v16, v8

    move-object/from16 v8, p1

    invoke-direct/range {v1 .. v8}, Lcom/android/server/pm/InstallPackageHelper;->commitPackageSettings(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;IZLcom/android/server/pm/ReconciledPackage;)V

    move-object/from16 v1, v20

    invoke-virtual {v1, v0}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v2

    if-eqz v2, :cond_207

    iget-object v2, v9, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mInstantAppRegistry:Lcom/android/server/pm/InstantAppRegistry;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v3

    invoke-virtual {v2, v0, v3}, Lcom/android/server/pm/InstantAppRegistry;->addInstantApp(II)V

    :cond_207
    invoke-virtual {v1}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/os/incremental/IncrementalManager;->isIncrementalPath(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_216

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lcom/android/server/pm/PackageSetting;->setLoadingProgress(F)Lcom/android/server/pm/PackageSetting;

    :cond_216
    return-object v11
.end method

.method enableCompressedPackage(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;)Z
    .registers 16

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->getDefParseFlags()I

    move-result v0

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    or-int/lit8 v0, v0, 0x40

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_12
    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string/jumbo v6, "setEnabledSetting"

    invoke-virtual {v4, v5, v6}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v4
    :try_end_1f
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_12 .. :try_end_1f} :catch_8b
    .catchall {:try_start_12 .. :try_end_1f} :catchall_88

    :try_start_1f
    invoke-direct {p0, p1, v0, v3}, Lcom/android/server/pm/InstallPackageHelper;->installStubPackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v6, v5}, Lcom/android/server/pm/AppDataHelper;->prepareAppDataAfterInstallLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v12, v6, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v12
    :try_end_2d
    .catchall {:try_start_1f .. :try_end_2d} :catchall_7c

    :try_start_2d
    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mSharedLibraries:Lcom/android/server/pm/SharedLibrariesImpl;

    const/4 v9, 0x0

    const/4 v10, 0x0

    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-static {v7}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v11

    move-object v7, v5

    move-object v8, p2

    invoke-virtual/range {v6 .. v11}, Lcom/android/server/pm/SharedLibrariesImpl;->updateSharedLibrariesLPw(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/parsing/pkg/AndroidPackage;Lcom/android/server/pm/PackageSetting;Ljava/util/Map;)V
    :try_end_3e
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_2d .. :try_end_3e} :catch_41
    .catchall {:try_start_2d .. :try_end_3e} :catchall_3f

    goto :goto_4a

    :catchall_3f
    move-exception v6

    goto :goto_7a

    :catch_41
    move-exception v6

    :try_start_42
    const-string v7, "PackageManager"

    const-string/jumbo v8, "updateAllSharedLibrariesLPw failed: "

    invoke-static {v7, v8, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4a
    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    sget-object v7, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;->DEFAULT:Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;

    const/4 v8, -0x1

    invoke-interface {v6, v5, v8, v7, v8}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onPackageInstalled(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;I)V

    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    monitor-exit v12
    :try_end_5a
    .catchall {:try_start_42 .. :try_end_5a} :catchall_3f

    if-eqz v4, :cond_5f

    :try_start_5c
    invoke-virtual {v4}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_5f
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_5c .. :try_end_5f} :catch_8b
    .catchall {:try_start_5c .. :try_end_5f} :catchall_88

    :cond_5f
    nop

    :try_start_60
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    const/16 v4, 0x27

    invoke-virtual {v3, v5, v8, v4}, Lcom/android/server/pm/AppDataHelper;->clearAppDataLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)V

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSplitCodePaths()[Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v6, v7}, Lcom/android/server/pm/dex/DexManager;->notifyPackageUpdated(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    monitor-exit v1
    :try_end_79
    .catchall {:try_start_60 .. :try_end_79} :catchall_88

    return v2

    :goto_7a
    :try_start_7a
    monitor-exit v12
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_3f

    :try_start_7b
    throw v6
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7c

    :catchall_7c
    move-exception v5

    if-eqz v4, :cond_87

    :try_start_7f
    invoke-virtual {v4}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_87

    :catchall_83
    move-exception v6

    :try_start_84
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_87
    :goto_87
    throw v5
    :try_end_88
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_84 .. :try_end_88} :catch_8b
    .catchall {:try_start_84 .. :try_end_88} :catchall_88

    :catchall_88
    move-exception v2

    goto/16 :goto_157

    :catch_8b
    move-exception v4

    const/4 v5, 0x2

    :try_start_8d
    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    const-string/jumbo v8, "setEnabledSetting"

    invoke-virtual {v6, v7, v8}, Lcom/android/server/pm/PackageManagerService;->freezePackage(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/pm/PackageFreezer;

    move-result-object v6
    :try_end_9a
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_8d .. :try_end_9a} :catch_f3
    .catchall {:try_start_8d .. :try_end_9a} :catchall_f1

    :try_start_9a
    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v7
    :try_end_9f
    .catchall {:try_start_9a .. :try_end_9f} :catchall_e5

    :try_start_9f
    iget-object v8, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/android/server/pm/Settings;->enableSystemPackageLPw(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    monitor-exit v7
    :try_end_ab
    .catchall {:try_start_9f .. :try_end_ab} :catchall_e2

    :try_start_ab
    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v8}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {p0, v7, v8, v9, v2}, Lcom/android/server/pm/InstallPackageHelper;->installPackageFromSystemLIF(Ljava/lang/String;[I[IZ)V
    :try_end_bb
    .catchall {:try_start_ab .. :try_end_bb} :catchall_e5

    if-eqz v6, :cond_c0

    :try_start_bd
    invoke-virtual {v6}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_c0
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_bd .. :try_end_c0} :catch_f3
    .catchall {:try_start_bd .. :try_end_c0} :catchall_f1

    :cond_c0
    :try_start_c0
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v2
    :try_end_c5
    .catchall {:try_start_c0 .. :try_end_c5} :catchall_88

    :try_start_c5
    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v6

    if-eqz v6, :cond_d8

    const-string v7, "android"

    invoke-virtual {v6, v5, v3, v7}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    :cond_d8
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    monitor-exit v2

    goto :goto_12e

    :catchall_df
    move-exception v3

    monitor-exit v2
    :try_end_e1
    .catchall {:try_start_c5 .. :try_end_e1} :catchall_df

    :goto_e1
    :try_start_e1
    throw v3
    :try_end_e2
    .catchall {:try_start_e1 .. :try_end_e2} :catchall_88

    :catchall_e2
    move-exception v2

    :try_start_e3
    monitor-exit v7
    :try_end_e4
    .catchall {:try_start_e3 .. :try_end_e4} :catchall_e2

    :try_start_e4
    throw v2
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_e5

    :catchall_e5
    move-exception v2

    if-eqz v6, :cond_f0

    :try_start_e8
    invoke-virtual {v6}, Lcom/android/server/pm/PackageFreezer;->close()V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_ec

    goto :goto_f0

    :catchall_ec
    move-exception v7

    :try_start_ed
    invoke-virtual {v2, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f0
    :goto_f0
    throw v2
    :try_end_f1
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_ed .. :try_end_f1} :catch_f3
    .catchall {:try_start_ed .. :try_end_f1} :catchall_f1

    :catchall_f1
    move-exception v2

    goto :goto_134

    :catch_f3
    move-exception v2

    :try_start_f4
    const-string v6, "PackageManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to restore system package:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_110
    .catchall {:try_start_f4 .. :try_end_110} :catchall_f1

    :try_start_110
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v2
    :try_end_115
    .catchall {:try_start_110 .. :try_end_115} :catchall_88

    :try_start_115
    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v6

    if-eqz v6, :cond_128

    const-string v7, "android"

    invoke-virtual {v6, v5, v3, v7}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    :cond_128
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    monitor-exit v2
    :try_end_12e
    .catchall {:try_start_115 .. :try_end_12e} :catchall_131

    :goto_12e
    nop

    :try_start_12f
    monitor-exit v1
    :try_end_130
    .catchall {:try_start_12f .. :try_end_130} :catchall_88

    return v3

    :catchall_131
    move-exception v3

    :try_start_132
    monitor-exit v2
    :try_end_133
    .catchall {:try_start_132 .. :try_end_133} :catchall_131

    goto :goto_e1

    :goto_134
    :try_start_134
    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v6
    :try_end_139
    .catchall {:try_start_134 .. :try_end_139} :catchall_88

    :try_start_139
    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {p1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v7

    if-eqz v7, :cond_14c

    const-string v8, "android"

    invoke-virtual {v7, v5, v3, v8}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    :cond_14c
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v3}, Lcom/android/server/pm/PackageManagerService;->writeSettingsLPrTEMP()V

    monitor-exit v6
    :try_end_152
    .catchall {:try_start_139 .. :try_end_152} :catchall_154

    nop

    :try_start_153
    throw v2
    :try_end_154
    .catchall {:try_start_153 .. :try_end_154} :catchall_88

    :catchall_154
    move-exception v2

    :try_start_155
    monitor-exit v6
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_154

    :try_start_156
    throw v2

    :goto_157
    monitor-exit v1
    :try_end_158
    .catchall {:try_start_156 .. :try_end_158} :catchall_88

    throw v2
.end method

.method getUidForVerifier(Landroid/content/pm/VerifierInfo;)I
    .registers 10

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    iget-object v2, p1, Landroid/content/pm/VerifierInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    const/4 v2, -0x1

    if-nez v1, :cond_16

    monitor-exit v0

    return v2

    :cond_16
    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v3

    array-length v3, v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_44

    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Verifier package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p1, Landroid/content/pm/VerifierInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " has more than one signature; ignoring"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_5 .. :try_end_43} :catchall_8f

    return v2

    :cond_44
    :try_start_44
    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/SigningDetails;->getSignatures()[Landroid/content/pm/Signature;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-virtual {v3}, Landroid/content/pm/Signature;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v4

    invoke-interface {v4}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v5
    :try_end_57
    .catch Ljava/security/cert/CertificateException; {:try_start_44 .. :try_end_57} :catch_8c
    .catchall {:try_start_44 .. :try_end_57} :catchall_8f

    nop

    :try_start_58
    iget-object v3, p1, Landroid/content/pm/VerifierInfo;->publicKey:Ljava/security/PublicKey;

    invoke-interface {v3}, Ljava/security/PublicKey;->getEncoded()[B

    move-result-object v3

    invoke-static {v3, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_86

    const-string v4, "PackageManager"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Verifier package "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p1, Landroid/content/pm/VerifierInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " does not have the expected public key; ignoring"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v0

    return v2

    :cond_86
    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v2

    monitor-exit v0

    return v2

    :catch_8c
    move-exception v3

    monitor-exit v0

    return v2

    :catchall_8f
    move-exception v1

    monitor-exit v0
    :try_end_91
    .catchall {:try_start_58 .. :try_end_91} :catchall_8f

    throw v1
.end method

.method handlePackagePostInstall(Lcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/InstallArgs;Z)V
    .registers 56

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iget v0, v3, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    and-int/lit16 v0, v0, 0x1000

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v0, :cond_10

    move v0, v5

    goto :goto_11

    :cond_10
    move v0, v4

    :goto_11
    move v6, v0

    iget v0, v3, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    const/high16 v7, 0x10000

    and-int/2addr v0, v7

    if-eqz v0, :cond_1b

    move v0, v5

    goto :goto_1c

    :cond_1b
    move v0, v4

    :goto_1c
    move/from16 v16, v0

    iget-object v0, v3, Lcom/android/server/pm/InstallArgs;->mInstallSource:Lcom/android/server/pm/InstallSource;

    iget-object v15, v0, Lcom/android/server/pm/InstallSource;->installerPackageName:Ljava/lang/String;

    iget-object v14, v3, Lcom/android/server/pm/InstallArgs;->mObserver:Landroid/content/pm/IPackageInstallObserver2;

    iget v13, v3, Lcom/android/server/pm/InstallArgs;->mDataLoaderType:I

    iget v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    if-ne v0, v5, :cond_2c

    move v0, v5

    goto :goto_2d

    :cond_2c
    move v0, v4

    :goto_2d
    move/from16 v17, v0

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    if-eqz v0, :cond_3b

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    if-eqz v0, :cond_3b

    move v0, v5

    goto :goto_3c

    :cond_3b
    move v0, v4

    :goto_3c
    move/from16 v18, v0

    iget-object v12, v2, Lcom/android/server/pm/PackageInstalledInfo;->mName:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz v17, :cond_4e

    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v7}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v7

    invoke-interface {v7, v12}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v7

    goto :goto_4f

    :cond_4e
    move-object v7, v0

    :goto_4f
    move-object v11, v7

    if-eqz v11, :cond_6f

    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageStateInternal;->isSystem()Z

    move-result v7

    if-eqz v7, :cond_6d

    invoke-interface {v11}, Lcom/android/server/pm/pkg/PackageStateInternal;->getPath()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6d

    goto :goto_6f

    :cond_6d
    move v7, v4

    goto :goto_70

    :cond_6f
    :goto_6f
    move v7, v5

    :goto_70
    move/from16 v40, v7

    if-eqz v17, :cond_b4

    if-eqz v40, :cond_b4

    const-string v4, "PackageManager"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " was removed before handlePackagePostInstall could be executed"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v4, -0x17

    iput v4, v2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    const-string v4, "Package was removed before install could complete."

    iput-object v4, v2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnMsg:Ljava/lang/String;

    iget-object v4, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    if-eqz v4, :cond_9e

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/InstallArgs;

    :cond_9e
    move-object v4, v0

    if-eqz v4, :cond_ae

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v7

    :try_start_a6
    invoke-virtual {v4, v5}, Lcom/android/server/pm/InstallArgs;->doPostDeleteLI(Z)Z

    monitor-exit v7

    goto :goto_ae

    :catchall_ab
    move-exception v0

    monitor-exit v7
    :try_end_ad
    .catchall {:try_start_a6 .. :try_end_ad} :catchall_ab

    throw v0

    :cond_ae
    :goto_ae
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v2, v14}, Lcom/android/server/pm/PackageManagerService;->notifyInstallObserver(Lcom/android/server/pm/PackageInstalledInfo;Landroid/content/pm/IPackageInstallObserver2;)V

    return-void

    :cond_b4
    if-eqz v17, :cond_529

    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iput-object v0, v7, Lcom/android/server/pm/PackageManagerService;->mPerUidReadTimeoutsCache:[Landroid/os/incremental/PerUidReadTimeouts;

    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    if-eqz v7, :cond_115

    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-boolean v7, v7, Lcom/android/server/pm/PackageRemovedInfo;->mIsExternal:Z

    if-eqz v7, :cond_110

    sget-boolean v7, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v7, :cond_eb

    const-string v7, "PackageManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "upgrading pkg "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v9, v9, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " is ASEC-hosted -> UNAVAILABLE"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_eb
    new-array v7, v5, [I

    iget-object v8, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget v8, v8, Lcom/android/server/pm/PackageRemovedInfo;->mUid:I

    aput v8, v7, v4

    move-object/from16 v23, v7

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v5}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v8, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v8, v8, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v24, 0x0

    move-object/from16 v19, v8

    move-object/from16 v22, v7

    invoke-virtual/range {v19 .. v24}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcast(ZZLjava/util/ArrayList;[ILandroid/content/IIntentReceiver;)V

    :cond_110
    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    invoke-virtual {v7, v6, v4}, Lcom/android/server/pm/PackageRemovedInfo;->sendPackageRemovedBroadcasts(ZZ)V

    :cond_115
    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mInstallerPackageName:Ljava/lang/String;

    if-eqz v7, :cond_11c

    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mInstallerPackageName:Ljava/lang/String;

    goto :goto_126

    :cond_11c
    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    if-eqz v7, :cond_125

    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v7, v7, Lcom/android/server/pm/PackageRemovedInfo;->mInstallerPackageName:Ljava/lang/String;

    goto :goto_126

    :cond_125
    move-object v7, v0

    :goto_126
    move-object v10, v7

    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v8}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v2, Lcom/android/server/pm/PackageInstalledInfo;->mNewUsers:[I

    invoke-virtual {v7, v8, v9}, Lcom/android/server/pm/PackageManagerService;->notifyInstantAppPackageInstalled(Ljava/lang/String;[I)V

    sget-object v7, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    sget-object v8, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    sget-object v9, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    sget-object v19, Lcom/android/server/pm/PackageManagerService;->EMPTY_INT_ARRAY:[I

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I

    if-eqz v0, :cond_148

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I

    array-length v0, v0

    if-nez v0, :cond_146

    goto :goto_148

    :cond_146
    move v0, v4

    goto :goto_149

    :cond_148
    :goto_148
    move v0, v5

    :goto_149
    move/from16 v41, v0

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mNewUsers:[I

    array-length v4, v0

    move-object/from16 v5, v19

    move-object/from16 v19, v10

    const/4 v10, 0x0

    move-object/from16 v51, v9

    move-object v9, v7

    move-object/from16 v7, v51

    :goto_158
    if-ge v10, v4, :cond_1c4

    move/from16 v20, v4

    aget v4, v0, v10

    invoke-interface {v11, v4}, Lcom/android/server/pm/pkg/PackageStateInternal;->getUserStateOrDefault(I)Lcom/android/server/pm/pkg/PackageUserStateInternal;

    move-result-object v21

    invoke-interface/range {v21 .. v21}, Lcom/android/server/pm/pkg/PackageUserStateInternal;->isInstantApp()Z

    move-result v21

    if-eqz v41, :cond_180

    if-eqz v21, :cond_175

    invoke-static {v8, v4}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v8

    move-object/from16 v23, v0

    move-object/from16 v24, v11

    move/from16 v25, v13

    goto :goto_1b9

    :cond_175
    invoke-static {v9, v4}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v9

    move-object/from16 v23, v0

    move-object/from16 v24, v11

    move/from16 v25, v13

    goto :goto_1b9

    :cond_180
    const/16 v22, 0x1

    move-object/from16 v23, v0

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mOrigUsers:[I

    move-object/from16 v24, v11

    array-length v11, v0

    move/from16 v25, v13

    const/4 v13, 0x0

    :goto_18c
    if-ge v13, v11, :cond_19c

    move/from16 v26, v11

    aget v11, v0, v13

    if-ne v11, v4, :cond_197

    const/16 v22, 0x0

    goto :goto_19c

    :cond_197
    add-int/lit8 v13, v13, 0x1

    move/from16 v11, v26

    goto :goto_18c

    :cond_19c
    :goto_19c
    if-eqz v22, :cond_1ac

    if-eqz v21, :cond_1a6

    invoke-static {v8, v4}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v0

    move-object v8, v0

    goto :goto_1b9

    :cond_1a6
    invoke-static {v9, v4}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v0

    move-object v9, v0

    goto :goto_1b9

    :cond_1ac
    if-eqz v21, :cond_1b4

    invoke-static {v5, v4}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v0

    move-object v5, v0

    goto :goto_1b9

    :cond_1b4
    invoke-static {v7, v4}, Lcom/android/internal/util/ArrayUtils;->appendInt([II)[I

    move-result-object v0

    move-object v7, v0

    :goto_1b9
    add-int/lit8 v10, v10, 0x1

    move/from16 v4, v20

    move-object/from16 v0, v23

    move-object/from16 v11, v24

    move/from16 v13, v25

    goto :goto_158

    :cond_1c4
    move-object/from16 v24, v11

    move/from16 v25, v13

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getStaticSharedLibName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_447

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mProcessLoggingHandler:Lcom/android/server/pm/ProcessLoggingHandler;

    iget-object v4, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getBaseApkPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/server/pm/ProcessLoggingHandler;->invalidateBaseApkHash(Ljava/lang/String;)V

    iget v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mUid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v4

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v42

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v10

    if-nez v42, :cond_1f6

    if-eqz v16, :cond_1f4

    goto :goto_1f6

    :cond_1f4
    const/4 v11, 0x0

    goto :goto_1f7

    :cond_1f6
    :goto_1f6
    const/4 v11, 0x1

    :goto_1f7
    move-object v13, v7

    move-object v7, v0

    move-object/from16 v43, v8

    move-object v8, v10

    move-object v10, v9

    move-object v9, v12

    move-object/from16 v44, v10

    move-object/from16 v3, v19

    move v10, v11

    move-object/from16 v45, v24

    move/from16 v11, v16

    move/from16 v46, v6

    move-object v6, v12

    move v12, v4

    move/from16 v48, v4

    move-object v4, v13

    move/from16 v47, v25

    move-object/from16 v13, v44

    move-object/from16 v49, v14

    move-object/from16 v14, v43

    move-object/from16 v50, v15

    move/from16 v15, v47

    invoke-virtual/range {v7 .. v15}, Lcom/android/server/pm/PackageManagerService;->sendPackageAddedForNewUsers(Lcom/android/server/pm/Computer;Ljava/lang/String;ZZI[I[II)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    move-object v7, v0

    const-string v0, "android.intent.extra.UID"

    iget v8, v2, Lcom/android/server/pm/PackageInstalledInfo;->mUid:I

    invoke-virtual {v7, v0, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    if-eqz v18, :cond_232

    const-string v0, "android.intent.extra.REPLACING"

    const/4 v8, 0x1

    invoke-virtual {v7, v0, v8}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_232
    const-string v0, "android.content.pm.extra.DATA_LOADER_TYPE"

    move/from16 v8, v47

    invoke-virtual {v7, v0, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v9

    :try_start_23e
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v10, v10, Lcom/android/server/pm/PackageManagerService;->mAppsFilter:Lcom/android/server/pm/AppsFilterImpl;

    const/16 v11, 0x3e8

    invoke-interface {v0, v6, v11}, Lcom/android/server/pm/Computer;->getPackageStateInternal(Ljava/lang/String;I)Lcom/android/server/pm/pkg/PackageStateInternal;

    move-result-object v11

    iget-object v12, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v12, v12, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v12}, Lcom/android/server/pm/Settings;->getPackagesLocked()Lcom/android/server/utils/WatchedArrayMap;

    move-result-object v12

    invoke-virtual {v10, v0, v11, v4, v12}, Lcom/android/server/pm/AppsFilterImpl;->getVisibilityAllowList(Lcom/android/server/pm/snapshot/PackageDataSnapshot;Lcom/android/server/pm/pkg/PackageStateInternal;[ILcom/android/server/utils/WatchedArrayMap;)Landroid/util/SparseArray;

    move-result-object v28

    monitor-exit v9
    :try_end_25b
    .catchall {:try_start_23e .. :try_end_25b} :catchall_43c

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v20, "android.intent.action.PACKAGE_ADDED"

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v29, 0x0

    move-object/from16 v19, v0

    move-object/from16 v21, v6

    move-object/from16 v22, v7

    move-object/from16 v26, v4

    move-object/from16 v27, v5

    invoke-virtual/range {v19 .. v29}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    if-eqz v3, :cond_291

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.PACKAGE_ADDED"

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v29, v0

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 v34, v3

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    :cond_291
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackage:Ljava/lang/String;

    if-eqz v0, :cond_2a3

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackage:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a3

    const/4 v0, 0x1

    goto :goto_2a4

    :cond_2a3
    const/4 v0, 0x0

    :goto_2a4
    if-eqz v0, :cond_2c3

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.PACKAGE_ADDED"

    const/16 v33, 0x0

    iget-object v10, v9, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackage:Ljava/lang/String;

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v29, v9

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 v34, v10

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    :cond_2c3
    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v9, Lcom/android/server/pm/PackageManagerService;->mRequiredInstallerPackage:Ljava/lang/String;

    if-eqz v9, :cond_2e6

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.PACKAGE_ADDED"

    const/high16 v33, 0x1000000

    iget-object v10, v9, Lcom/android/server/pm/PackageManagerService;->mRequiredInstallerPackage:Ljava/lang/String;

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v29, v9

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 v34, v10

    move-object/from16 v36, v44

    move-object/from16 v37, v5

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    :cond_2e6
    if-eqz v18, :cond_36f

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.PACKAGE_REPLACED"

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    iget-object v10, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v10, v10, Lcom/android/server/pm/PackageRemovedInfo;->mBroadcastAllowList:Landroid/util/SparseArray;

    const/16 v39, 0x0

    move-object/from16 v29, v9

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    move-object/from16 v38, v10

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    if-eqz v3, :cond_324

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.PACKAGE_REPLACED"

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v29, v9

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 v34, v3

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    :cond_324
    if-eqz v0, :cond_343

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.PACKAGE_REPLACED"

    const/16 v33, 0x0

    iget-object v10, v9, Lcom/android/server/pm/PackageManagerService;->mRequiredVerifierPackage:Ljava/lang/String;

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v29, v9

    move-object/from16 v31, v6

    move-object/from16 v32, v7

    move-object/from16 v34, v10

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    :cond_343
    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string v30, "android.intent.action.MY_PACKAGE_REPLACED"

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const/16 v38, 0x0

    iget-object v10, v1, Lcom/android/server/pm/InstallPackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    const/16 v11, 0x137

    invoke-virtual {v10, v11}, Lcom/android/server/pm/BroadcastHelper;->getTemporaryAppAllowlistBroadcastOptions(I)Landroid/app/BroadcastOptions;

    move-result-object v10

    invoke-virtual {v10}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v39

    move-object/from16 v29, v9

    move-object/from16 v34, v6

    move-object/from16 v36, v4

    move-object/from16 v37, v5

    invoke-virtual/range {v29 .. v39}, Lcom/android/server/pm/PackageManagerService;->sendPackageBroadcast(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;ILjava/lang/String;Landroid/content/IIntentReceiver;[I[ILandroid/util/SparseArray;Landroid/os/Bundle;)V

    move-object/from16 v12, v43

    move-object/from16 v11, v44

    move-object/from16 v10, v50

    goto :goto_3b5

    :cond_36f
    if-eqz p3, :cond_3af

    iget-object v9, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v9

    if-nez v9, :cond_3af

    sget-boolean v9, Lcom/android/server/pm/PackageManagerService;->DEBUG_BACKUP:Z

    if-eqz v9, :cond_3a3

    const-string v9, "PackageManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Post-restore of "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " sending FIRST_LAUNCH in "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-static/range {v44 .. v44}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3a3
    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    move-object/from16 v12, v43

    move-object/from16 v11, v44

    move-object/from16 v10, v50

    invoke-virtual {v9, v6, v10, v11, v12}, Lcom/android/server/pm/BroadcastHelper;->sendFirstLaunchBroadcast(Ljava/lang/String;Ljava/lang/String;[I[I)V

    goto :goto_3b5

    :cond_3af
    move-object/from16 v12, v43

    move-object/from16 v11, v44

    move-object/from16 v10, v50

    :goto_3b5
    iget-object v9, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v9

    if-eqz v9, :cond_439

    if-nez v18, :cond_3ec

    iget-object v9, v1, Lcom/android/server/pm/InstallPackageHelper;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    const-class v13, Landroid/os/storage/StorageManager;

    invoke-virtual {v9, v13}, Lcom/android/server/pm/PackageManagerServiceInjector;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/os/storage/StorageManager;

    iget-object v13, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v13}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getVolumeUuid()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/os/storage/StorageManager;->convert(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/os/storage/StorageManager;->findVolumeByUuid(Ljava/lang/String;)Landroid/os/storage/VolumeInfo;

    move-result-object v13

    iget-object v14, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v14

    invoke-static {v13, v14}, Lcom/android/server/pm/PackageManagerServiceUtils;->getPackageExternalStorageType(Landroid/os/storage/VolumeInfo;Z)I

    move-result v14

    if-eqz v14, :cond_3ec

    const/16 v15, 0xb5

    invoke-static {v15, v14, v6}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;)V

    :cond_3ec
    sget-boolean v9, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v9, :cond_411

    const-string v9, "PackageManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v14, "upgrading pkg "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " is external"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v13}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_411
    const/4 v9, 0x1

    new-array v13, v9, [I

    iget-object v14, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v14}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v14

    const/4 v15, 0x0

    aput v14, v13, v15

    move-object/from16 v23, v13

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v9}, Ljava/util/ArrayList;-><init>(I)V

    move-object v9, v13

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v13, v1, Lcom/android/server/pm/InstallPackageHelper;->mBroadcastHelper:Lcom/android/server/pm/BroadcastHelper;

    const/16 v20, 0x1

    const/16 v21, 0x1

    const/16 v24, 0x0

    move-object/from16 v19, v13

    move-object/from16 v22, v9

    invoke-virtual/range {v19 .. v24}, Lcom/android/server/pm/BroadcastHelper;->sendResourcesChangedBroadcast(ZZLjava/util/ArrayList;[ILandroid/content/IIntentReceiver;)V

    goto/16 :goto_4ab

    :cond_439
    const/4 v15, 0x0

    goto/16 :goto_4ab

    :catchall_43c
    move-exception v0

    move-object/from16 v12, v43

    move-object/from16 v11, v44

    move-object/from16 v10, v50

    :goto_443
    :try_start_443
    monitor-exit v9
    :try_end_444
    .catchall {:try_start_443 .. :try_end_444} :catchall_445

    throw v0

    :catchall_445
    move-exception v0

    goto :goto_443

    :cond_447
    move/from16 v46, v6

    move-object v4, v7

    move-object v11, v9

    move-object v6, v12

    move-object/from16 v49, v14

    move-object v10, v15

    move-object/from16 v3, v19

    move-object/from16 v45, v24

    const/4 v15, 0x0

    move-object v12, v8

    move/from16 v8, v25

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mLibraryConsumers:Ljava/util/ArrayList;

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_4ab

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    if-nez v18, :cond_472

    iget-object v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface {v7}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getStaticSharedLibName()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_472

    const/16 v22, 0x1

    goto :goto_474

    :cond_472
    move/from16 v22, v15

    :goto_474
    const/4 v7, 0x0

    :goto_475
    iget-object v9, v2, Lcom/android/server/pm/PackageInstalledInfo;->mLibraryConsumers:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_4ac

    iget-object v9, v2, Lcom/android/server/pm/PackageInstalledInfo;->mLibraryConsumers:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v13, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-interface {v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v21

    new-instance v14, Ljava/util/ArrayList;

    invoke-interface {v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v9}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getUid()I

    move-result v24

    const/16 v25, 0x0

    move-object/from16 v19, v13

    move-object/from16 v20, v0

    move-object/from16 v23, v14

    invoke-virtual/range {v19 .. v25}, Lcom/android/server/pm/PackageManagerService;->sendPackageChangedBroadcast(Lcom/android/server/pm/Computer;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    const/4 v15, 0x0

    goto :goto_475

    :cond_4ab
    :goto_4ab
    nop

    :cond_4ac
    array-length v0, v11

    if-lez v0, :cond_4bd

    array-length v0, v11

    const/4 v7, 0x0

    :goto_4b1
    if-ge v7, v0, :cond_4bd

    aget v9, v11, v7

    iget-object v13, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v13, v6, v9}, Lcom/android/server/pm/PackageManagerService;->restorePermissionsAndUpdateRolesForNewUserInstall(Ljava/lang/String;I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_4b1

    :cond_4bd
    if-eqz v41, :cond_4c9

    if-nez v18, :cond_4c9

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mUid:I

    invoke-virtual {v0, v6, v7}, Lcom/android/server/pm/PackageManagerService;->notifyPackageAdded(Ljava/lang/String;I)V

    goto :goto_4d0

    :cond_4c9
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v7, v2, Lcom/android/server/pm/PackageInstalledInfo;->mUid:I

    invoke-virtual {v0, v6, v7}, Lcom/android/server/pm/PackageManagerService;->notifyPackageChanged(Ljava/lang/String;I)V

    :goto_4d0
    const/16 v0, 0xc26

    invoke-direct/range {p0 .. p0}, Lcom/android/server/pm/InstallPackageHelper;->getUnknownSourcesSettings()I

    move-result v7

    invoke-static {v0, v7}, Landroid/util/EventLog;->writeEvent(II)I

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    if-eqz v0, :cond_4e2

    iget-object v0, v2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mArgs:Lcom/android/server/pm/InstallArgs;

    goto :goto_4e3

    :cond_4e2
    const/4 v0, 0x0

    :goto_4e3
    move-object v7, v0

    if-eqz v7, :cond_4fc

    if-nez v46, :cond_4ee

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, v7}, Lcom/android/server/pm/PackageManagerService;->scheduleDeferredNoKillPostDelete(Lcom/android/server/pm/InstallArgs;)V

    goto :goto_503

    :cond_4ee
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v9, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v9

    const/4 v0, 0x1

    :try_start_4f4
    invoke-virtual {v7, v0}, Lcom/android/server/pm/InstallArgs;->doPostDeleteLI(Z)Z

    monitor-exit v9

    goto :goto_503

    :catchall_4f9
    move-exception v0

    monitor-exit v9
    :try_end_4fb
    .catchall {:try_start_4f4 .. :try_end_4fb} :catchall_4f9

    throw v0

    :cond_4fc
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v0

    invoke-virtual {v0}, Ldalvik/system/VMRuntime;->requestConcurrentGC()V

    :goto_503
    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    array-length v9, v11

    const/4 v13, 0x0

    :goto_50b
    if-ge v13, v9, :cond_525

    aget v14, v11, v13

    move-object/from16 v19, v3

    move-object v15, v4

    const-wide/16 v3, 0x0

    invoke-interface {v0, v6, v3, v4, v14}, Lcom/android/server/pm/Computer;->getPackageInfo(Ljava/lang/String;JI)Landroid/content/pm/PackageInfo;

    move-result-object v3

    if-eqz v3, :cond_51f

    iget-object v4, v1, Lcom/android/server/pm/InstallPackageHelper;->mDexManager:Lcom/android/server/pm/dex/DexManager;

    invoke-virtual {v4, v3, v14}, Lcom/android/server/pm/dex/DexManager;->notifyPackageInstalled(Landroid/content/pm/PackageInfo;I)V

    :cond_51f
    add-int/lit8 v13, v13, 0x1

    move-object v4, v15

    move-object/from16 v3, v19

    goto :goto_50b

    :cond_525
    move-object/from16 v19, v3

    move-object v15, v4

    goto :goto_532

    :cond_529
    move/from16 v46, v6

    move-object/from16 v45, v11

    move-object v6, v12

    move v8, v13

    move-object/from16 v49, v14

    move-object v10, v15

    :goto_532
    if-eqz v17, :cond_538

    if-eqz v18, :cond_538

    const/4 v4, 0x1

    goto :goto_539

    :cond_538
    const/4 v4, 0x0

    :goto_539
    move v0, v4

    if-eqz v0, :cond_54e

    if-eqz v46, :cond_546

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    move-object/from16 v4, v49

    invoke-virtual {v3, v2, v4}, Lcom/android/server/pm/PackageManagerService;->scheduleDeferredPendingKillInstallObserver(Lcom/android/server/pm/PackageInstalledInfo;Landroid/content/pm/IPackageInstallObserver2;)V

    goto :goto_555

    :cond_546
    move-object/from16 v4, v49

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v3, v2, v4}, Lcom/android/server/pm/PackageManagerService;->scheduleDeferredNoKillInstallObserver(Lcom/android/server/pm/PackageInstalledInfo;Landroid/content/pm/IPackageInstallObserver2;)V

    goto :goto_555

    :cond_54e
    move-object/from16 v4, v49

    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v3, v2, v4}, Lcom/android/server/pm/PackageManagerService;->notifyInstallObserver(Lcom/android/server/pm/PackageInstalledInfo;Landroid/content/pm/IPackageInstallObserver2;)V

    :goto_555
    iget-object v3, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Lcom/android/server/pm/PackageManagerService;->schedulePruneUnusedStaticSharedLibraries(Z)V

    move-object/from16 v3, p2

    iget-object v5, v3, Lcom/android/server/pm/InstallArgs;->mTraceMethod:Ljava/lang/String;

    if-eqz v5, :cond_56b

    const-wide/32 v11, 0x40000

    iget-object v5, v3, Lcom/android/server/pm/InstallArgs;->mTraceMethod:Ljava/lang/String;

    iget v7, v3, Lcom/android/server/pm/InstallArgs;->mTraceCookie:I

    invoke-static {v11, v12, v5, v7}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    :cond_56b
    return-void
.end method

.method public installExistingPackageAsUser(Ljava/lang/String;IIILjava/util/List;Landroid/content/IntentSender;)I
    .registers 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "III",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/IntentSender;",
            ")I"
        }
    .end annotation

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v0, :cond_51

    const-string v0, "PackageManager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "installExistingPackageAsUser package="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " userId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " installFlags="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " installReason="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " allowlistedRestrictedPermissions="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v12, p5

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_53

    :cond_51
    move-object/from16 v12, p5

    :goto_53
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INSTALL_PACKAGES"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_97

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    const-string v1, "com.android.permission.INSTALL_EXISTING_PACKAGES"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_6c

    goto :goto_97

    :cond_6c
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Neither user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nor current process has "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "android.permission.INSTALL_PACKAGES"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_97
    :goto_97
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v14

    const/4 v4, 0x1

    const/4 v5, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "installExistingPackage for user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-object v1, v14

    move v2, v13

    move/from16 v3, p2

    invoke-interface/range {v1 .. v6}, Lcom/android/server/pm/Computer;->enforceCrossUserPermission(IIZZLjava/lang/String;)V

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    const-string/jumbo v1, "no_install_apps"

    invoke-virtual {v0, v9, v1}, Lcom/android/server/pm/PackageManagerService;->isUserRestricted(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c7

    const/16 v0, -0x6f

    return v0

    :cond_c7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v15

    const/4 v1, 0x0

    and-int/lit16 v0, v10, 0x800

    if-eqz v0, :cond_d2

    const/4 v0, 0x1

    goto :goto_d3

    :cond_d2
    const/4 v0, 0x0

    :goto_d3
    move v4, v0

    and-int/lit16 v0, v10, 0x4000

    if-eqz v0, :cond_da

    const/4 v0, 0x1

    goto :goto_db

    :cond_da
    const/4 v0, 0x0

    :goto_db
    move v3, v0

    :try_start_dc
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v2
    :try_end_e1
    .catchall {:try_start_dc .. :try_end_e1} :catchall_260

    :try_start_e1
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v0

    iget-object v6, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v6, v8}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v6
    :try_end_ef
    .catchall {:try_start_e1 .. :try_end_ef} :catchall_255

    const/16 v18, -0x3

    if-nez v6, :cond_ff

    :try_start_f3
    monitor-exit v2
    :try_end_f4
    .catchall {:try_start_f3 .. :try_end_f4} :catchall_f8

    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v18

    :catchall_f8
    move-exception v0

    move/from16 v18, v3

    move/from16 v20, v4

    goto/16 :goto_25c

    :cond_ff
    :try_start_ff
    invoke-static {v13}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v5

    invoke-interface {v0, v13, v5}, Lcom/android/server/pm/Computer;->canViewInstantApps(II)Z

    move-result v5
    :try_end_107
    .catchall {:try_start_ff .. :try_end_107} :catchall_255

    if-nez v5, :cond_14a

    const/4 v5, 0x0

    move-object/from16 v20, v0

    :try_start_10c
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v0}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v0
    :try_end_114
    .catchall {:try_start_10c .. :try_end_114} :catchall_141

    move/from16 v21, v1

    :try_start_116
    array-length v1, v0

    move/from16 v22, v5

    const/4 v5, 0x0

    :goto_11a
    if-ge v5, v1, :cond_138

    aget v23, v0, v5

    move/from16 v24, v23

    move-object/from16 v23, v0

    move/from16 v0, v24

    invoke-virtual {v6, v0}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v24

    const/16 v19, 0x1

    xor-int/lit8 v24, v24, 0x1

    move/from16 v22, v24

    if-eqz v22, :cond_133

    move/from16 v5, v22

    goto :goto_13a

    :cond_133
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, v23

    goto :goto_11a

    :cond_138
    move/from16 v5, v22

    :goto_13a
    if-nez v5, :cond_14e

    monitor-exit v2
    :try_end_13d
    .catchall {:try_start_116 .. :try_end_13d} :catchall_17b

    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v18

    :catchall_141
    move-exception v0

    move/from16 v21, v1

    move/from16 v18, v3

    move/from16 v20, v4

    goto/16 :goto_25c

    :cond_14a
    move-object/from16 v20, v0

    move/from16 v21, v1

    :cond_14e
    :try_start_14e
    invoke-virtual {v6, v9}, Lcom/android/server/pm/PackageSetting;->getInstalled(I)Z

    move-result v0
    :try_end_152
    .catchall {:try_start_14e .. :try_end_152} :catchall_24d

    if-nez v0, :cond_184

    const/4 v0, 0x1

    :try_start_155
    invoke-virtual {v6, v0, v9}, Lcom/android/server/pm/PackageSetting;->setInstalled(ZI)V

    const/4 v5, 0x0

    invoke-virtual {v6, v5, v9}, Lcom/android/server/pm/PackageSetting;->setHidden(ZI)V

    invoke-virtual {v6, v11, v9}, Lcom/android/server/pm/PackageSetting;->setInstallReason(II)V

    invoke-virtual {v6, v5, v9}, Lcom/android/server/pm/PackageSetting;->setUninstallReason(II)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {v6, v0, v1, v9}, Lcom/android/server/pm/PackageSetting;->setFirstInstallTime(JI)Lcom/android/server/pm/PackageSetting;

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v9}, Lcom/android/server/pm/Settings;->writePackageRestrictionsLPr(I)V

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v0, v6}, Lcom/android/server/pm/Settings;->writeKernelMappingLPr(Lcom/android/server/pm/PackageSetting;)V

    const/4 v0, 0x1

    move/from16 v21, v0

    goto :goto_190

    :catchall_17b
    move-exception v0

    move/from16 v18, v3

    move/from16 v20, v4

    move/from16 v1, v21

    goto/16 :goto_25c

    :cond_184
    const/4 v5, 0x0

    if-eqz v3, :cond_190

    invoke-virtual {v6, v9}, Lcom/android/server/pm/PackageSetting;->getInstantApp(I)Z

    move-result v0
    :try_end_18b
    .catchall {:try_start_155 .. :try_end_18b} :catchall_17b

    if-eqz v0, :cond_190

    const/4 v0, 0x1

    move/from16 v21, v0

    :cond_190
    :goto_190
    :try_start_190
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mInjector:Lcom/android/server/pm/PackageManagerServiceInjector;

    invoke-static {v0, v6, v9, v4, v3}, Lcom/android/server/pm/ScanPackageUtils;->setInstantAppForUser(Lcom/android/server/pm/PackageManagerServiceInjector;Lcom/android/server/pm/PackageSetting;IZZ)V

    monitor-exit v2
    :try_end_198
    .catchall {:try_start_190 .. :try_end_198} :catchall_24d

    if-eqz v21, :cond_241

    :try_start_19a
    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    if-eqz v0, :cond_1dc

    new-instance v0, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;

    invoke-direct {v0}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;-><init>()V

    move-object v1, v0

    const/high16 v0, 0x400000

    and-int/2addr v0, v10

    if-eqz v0, :cond_1b7

    nop

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getRequestedPermissions()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;->setAllowlistedRestrictedPermissions(Ljava/util/List;)V

    :cond_1b7
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v0, v0, Lcom/android/server/pm/PackageManagerService;->mPermissionManager:Lcom/android/server/pm/permission/PermissionManagerServiceInternal;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams$Builder;->build()Lcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;

    move-result-object v5

    move-object/from16 v20, v1

    const/4 v1, -0x1

    invoke-interface {v0, v2, v1, v5, v9}, Lcom/android/server/pm/permission/PermissionManagerServiceInternal;->onPackageInstalled(Lcom/android/server/pm/parsing/pkg/AndroidPackage;ILcom/android/server/pm/permission/PermissionManagerServiceInternal$PackageInstalledParams;I)V

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1ce
    .catchall {:try_start_19a .. :try_end_1ce} :catchall_260

    :try_start_1ce
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mAppDataHelper:Lcom/android/server/pm/AppDataHelper;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/pm/AppDataHelper;->prepareAppDataAfterInstallLIF(Lcom/android/server/pm/parsing/pkg/AndroidPackage;)V

    monitor-exit v1

    goto :goto_1dc

    :catchall_1d9
    move-exception v0

    monitor-exit v1
    :try_end_1db
    .catchall {:try_start_1ce .. :try_end_1db} :catchall_1d9

    :try_start_1db
    throw v0

    :cond_1dc
    :goto_1dc
    iget-object v1, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v2

    const/4 v0, 0x0

    move/from16 v18, v3

    move-object/from16 v3, p1

    move/from16 v20, v4

    move-object v4, v6

    const/4 v8, 0x1

    const/16 v17, 0x0

    move/from16 v5, p2

    move-object/from16 v25, v6

    move v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/pm/PackageManagerService;->sendPackageAddedForUser(Lcom/android/server/pm/Computer;Ljava/lang/String;Lcom/android/server/pm/pkg/PackageStateInternal;II)V

    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v0, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v1
    :try_end_1fa
    .catchall {:try_start_1db .. :try_end_1fa} :catchall_260

    :try_start_1fa
    iget-object v0, v7, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    new-array v2, v8, [I

    aput v9, v2, v17
    :try_end_200
    .catchall {:try_start_1fa .. :try_end_200} :catchall_23a

    move-object/from16 v6, v25

    :try_start_202
    invoke-virtual {v0, v6, v2}, Lcom/android/server/pm/PackageManagerService;->updateSequenceNumberLP(Lcom/android/server/pm/PackageSetting;[I)V

    monitor-exit v1
    :try_end_206
    .catchall {:try_start_202 .. :try_end_206} :catchall_236

    :try_start_206
    new-instance v0, Lcom/android/server/pm/PackageInstalledInfo;

    invoke-direct {v0, v8}, Lcom/android/server/pm/PackageInstalledInfo;-><init>(I)V

    invoke-virtual {v6}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    new-array v1, v8, [I

    aput v9, v1, v17

    iput-object v1, v0, Lcom/android/server/pm/PackageInstalledInfo;->mNewUsers:[I

    new-instance v5, Lcom/android/server/pm/PostInstallData;

    const/4 v4, 0x0

    new-instance v3, Lcom/android/server/pm/InstallPackageHelper$$ExternalSyntheticLambda1;

    move-object v1, v3

    move-object/from16 v2, p0

    move-object v8, v3

    move-object/from16 v3, p1

    move-object v10, v4

    move/from16 v4, p2

    move-object v11, v5

    move-object/from16 v5, p6

    move-object/from16 v17, v6

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/server/pm/InstallPackageHelper$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/pm/InstallPackageHelper;Ljava/lang/String;ILandroid/content/IntentSender;Lcom/android/server/pm/PackageInstalledInfo;)V

    invoke-direct {v11, v10, v0, v8}, Lcom/android/server/pm/PostInstallData;-><init>(Lcom/android/server/pm/InstallArgs;Lcom/android/server/pm/PackageInstalledInfo;Ljava/lang/Runnable;)V

    move-object v1, v11

    invoke-virtual {v7, v9, v0, v1}, Lcom/android/server/pm/InstallPackageHelper;->restoreAndPostInstall(ILcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/PostInstallData;)V
    :try_end_235
    .catchall {:try_start_206 .. :try_end_235} :catchall_260

    goto :goto_247

    :catchall_236
    move-exception v0

    move-object/from16 v17, v6

    goto :goto_23d

    :catchall_23a
    move-exception v0

    move-object/from16 v17, v25

    :goto_23d
    :try_start_23d
    monitor-exit v1
    :try_end_23e
    .catchall {:try_start_23d .. :try_end_23e} :catchall_23f

    :try_start_23e
    throw v0
    :try_end_23f
    .catchall {:try_start_23e .. :try_end_23f} :catchall_260

    :catchall_23f
    move-exception v0

    goto :goto_23d

    :cond_241
    move/from16 v18, v3

    move/from16 v20, v4

    move-object/from16 v17, v6

    :goto_247
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    nop

    const/4 v0, 0x1

    return v0

    :catchall_24d
    move-exception v0

    move/from16 v18, v3

    move/from16 v20, v4

    move/from16 v1, v21

    goto :goto_25c

    :catchall_255
    move-exception v0

    move/from16 v21, v1

    move/from16 v18, v3

    move/from16 v20, v4

    :goto_25c
    :try_start_25c
    monitor-exit v2
    :try_end_25d
    .catchall {:try_start_25c .. :try_end_25d} :catchall_25e

    :try_start_25d
    throw v0
    :try_end_25e
    .catchall {:try_start_25d .. :try_end_25e} :catchall_260

    :catchall_25e
    move-exception v0

    goto :goto_25c

    :catchall_260
    move-exception v0

    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw v0
.end method

.method public installLocationPolicy(Landroid/content/pm/PackageInfoLite;I)I
    .registers 10

    iget-object v0, p1, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    iget v1, p1, Landroid/content/pm/PackageInfoLite;->installLocation:I

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v2

    :try_start_9
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v3, v0}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    if-eqz v3, :cond_37

    and-int/lit8 v4, p2, 0x2

    if-eqz v4, :cond_34

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSystem()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_22

    monitor-exit v2

    return v5

    :cond_22
    if-ne v1, v5, :cond_26

    monitor-exit v2

    return v5

    :cond_26
    const/4 v4, 0x2

    if-ne v1, v4, :cond_2a

    goto :goto_37

    :cond_2a
    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isExternalStorage()Z

    move-result v6

    if-eqz v6, :cond_32

    monitor-exit v2

    return v4

    :cond_32
    monitor-exit v2

    return v5

    :cond_34
    const/4 v4, -0x4

    monitor-exit v2

    return v4

    :cond_37
    :goto_37
    monitor-exit v2
    :try_end_38
    .catchall {:try_start_9 .. :try_end_38} :catchall_3b

    iget v2, p1, Landroid/content/pm/PackageInfoLite;->recommendedInstallLocation:I

    return v2

    :catchall_3b
    move-exception v3

    :try_start_3c
    monitor-exit v2
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_3b

    throw v3
.end method

.method public installPackagesFromDir(Ljava/io/File;Ljava/util/List;IILcom/android/server/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;)V
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;II",
            "Lcom/android/server/pm/parsing/PackageParser2;",
            "Ljava/util/concurrent/ExecutorService;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p3

    move/from16 v4, p4

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/util/ArrayUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v0

    const-string v6, "PackageManager"

    if-eqz v0, :cond_2b

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "No files in app dir "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2b
    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_PACKAGE_SCANNING:Z

    if-eqz v0, :cond_5d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Scanning app dir "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " scanFlags="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, " flags=0x"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5d
    new-instance v0, Lcom/android/server/pm/ParallelPackageParser;

    move-object/from16 v7, p2

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-direct {v0, v8, v9, v7}, Lcom/android/server/pm/ParallelPackageParser;-><init>(Lcom/android/server/pm/parsing/PackageParser2;Ljava/util/concurrent/ExecutorService;Ljava/util/List;)V

    move-object v10, v0

    const/4 v0, 0x0

    array-length v11, v5

    const/4 v13, 0x0

    :goto_6c
    if-ge v13, v11, :cond_ce

    aget-object v15, v5, v13

    invoke-static {v15}, Landroid/content/pm/parsing/ApkLiteParseUtils;->isApkFile(Ljava/io/File;)Z

    move-result v16

    if-nez v16, :cond_7c

    invoke-virtual {v15}, Ljava/io/File;->isDirectory()Z

    move-result v16

    if-eqz v16, :cond_88

    :cond_7c
    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v16

    invoke-static/range {v16 .. v16}, Lcom/android/server/pm/PackageInstallerService;->isStageName(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_88

    const/4 v14, 0x1

    goto :goto_89

    :cond_88
    const/4 v14, 0x0

    :goto_89
    if-nez v14, :cond_8e

    move-object/from16 v17, v5

    goto :goto_c7

    :cond_8e
    const/high16 v16, 0x1000000

    and-int v16, v4, v16

    if-eqz v16, :cond_c0

    new-instance v12, Lcom/android/server/pm/parsing/PackageCacher;

    iget-object v2, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageManagerService;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v12, v2}, Lcom/android/server/pm/parsing/PackageCacher;-><init>(Ljava/io/File;)V

    move-object v2, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v5

    const-string v5, "Dropping cache of "

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v15}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2, v15}, Lcom/android/server/pm/parsing/PackageCacher;->cleanCachedResult(Ljava/io/File;)V

    goto :goto_c2

    :cond_c0
    move-object/from16 v17, v5

    :goto_c2
    invoke-virtual {v10, v15, v3}, Lcom/android/server/pm/ParallelPackageParser;->submit(Ljava/io/File;I)V

    add-int/lit8 v0, v0, 0x1

    :goto_c7
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, p1

    move-object/from16 v5, v17

    goto :goto_6c

    :cond_ce
    move-object/from16 v17, v5

    move v2, v0

    :goto_d1
    if-lez v2, :cond_1f2

    invoke-virtual {v10}, Lcom/android/server/pm/ParallelPackageParser;->take()Lcom/android/server/pm/ParallelPackageParser$ParseResult;

    move-result-object v5

    iget-object v11, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->throwable:Ljava/lang/Throwable;

    const/4 v12, 0x1

    const/4 v13, 0x0

    const-string v15, ": "

    if-nez v11, :cond_15a

    iget-object v0, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->parsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->isStaticSharedLibrary()Z

    move-result v0

    if-eqz v0, :cond_ec

    iget-object v0, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->parsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerService;->renameStaticSharedLibraryPackage(Lcom/android/server/pm/parsing/pkg/ParsedPackage;)V

    :cond_ec
    :try_start_ec
    iget-object v0, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->parsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceStub;->get()Lcom/android/server/pm/PackageManagerServiceStub;

    move-result-object v14

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPath()Ljava/lang/String;

    move-result-object v8

    const-string v9, "boot scanning"

    invoke-virtual {v14, v7, v8, v9}, Lcom/android/server/pm/PackageManagerServiceStub;->shouldIgnoreApp(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12a

    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mUserManager:Lcom/android/server/pm/UserManagerService;

    invoke-virtual {v7}, Lcom/android/server/pm/UserManagerService;->getUserIds()[I

    move-result-object v20

    iget-object v7, v1, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v7, v7, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-interface {v0}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v7

    if-eqz v7, :cond_127

    iget-object v8, v1, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v18, v8

    move-object/from16 v19, v7

    invoke-virtual/range {v18 .. v23}, Lcom/android/server/pm/RemovePackageHelper;->removePackageDataLIF(Lcom/android/server/pm/PackageSetting;[ILcom/android/server/pm/PackageRemovedInfo;IZ)V

    :cond_127
    const/4 v7, 0x1

    goto/16 :goto_1cd

    :cond_12a
    iget-object v7, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->parsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    const/4 v8, 0x0

    invoke-direct {v1, v7, v3, v4, v8}, Lcom/android/server/pm/InstallPackageHelper;->addForInitLI(Lcom/android/server/pm/parsing/pkg/ParsedPackage;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    :try_end_130
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_ec .. :try_end_130} :catch_132

    nop

    goto :goto_188

    :catch_132
    move-exception v0

    iget v12, v0, Lcom/android/server/pm/PackageManagerException;->error:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to scan "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->scanFile:Ljava/io/File;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v13}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_188

    :cond_15a
    instance-of v0, v11, Lcom/android/server/pm/PackageManagerException;

    if-eqz v0, :cond_1d7

    move-object v0, v11

    check-cast v0, Lcom/android/server/pm/PackageManagerException;

    iget v12, v0, Lcom/android/server/pm/PackageManagerException;->error:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to parse "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->scanFile:Ljava/io/File;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v13}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    :goto_188
    const/high16 v0, 0x800000

    and-int/2addr v0, v4

    if-eqz v0, :cond_199

    const/4 v7, 0x1

    if-eq v12, v7, :cond_199

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mApexManager:Lcom/android/server/pm/ApexManager;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7, v13}, Lcom/android/server/pm/ApexManager;->reportErrorWithApkInApex(Ljava/lang/String;Ljava/lang/String;)V

    :cond_199
    const/high16 v0, 0x10000

    and-int/2addr v0, v4

    if-nez v0, :cond_1cc

    const/4 v7, 0x1

    if-eq v12, v7, :cond_1cd

    const/4 v0, 0x5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Deleting invalid package at "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->scanFile:Ljava/io/File;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    iget-object v8, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->scanFile:Ljava/io/File;

    invoke-virtual {v0, v8}, Lcom/android/server/pm/RemovePackageHelper;->removeCodePathLI(Ljava/io/File;)V

    goto :goto_1cd

    :cond_1cc
    const/4 v7, 0x1

    :cond_1cd
    :goto_1cd
    add-int/lit8 v2, v2, -0x1

    move-object/from16 v7, p2

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    goto/16 :goto_d1

    :cond_1d7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unexpected exception occurred while parsing "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/android/server/pm/ParallelPackageParser$ParseResult;->scanFile:Ljava/io/File;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6, v11}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :cond_1f2
    return-void
.end method

.method installSystemStubPackages(Ljava/util/List;I)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    const-string v1, "android"

    const/4 v2, 0x0

    if-ltz v0, :cond_6e

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4, v3}, Lcom/android/server/pm/Settings;->isDisabledSystemPackageLPr(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_6b

    :cond_1f
    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v4, v3}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    if-nez v4, :cond_2f

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_6b

    :cond_2f
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v5, v5, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v5, v3}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v5

    if-eqz v5, :cond_44

    invoke-virtual {v5, v2}, Lcom/android/server/pm/PackageSetting;->getEnabled(I)I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_44

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_6b

    :cond_44
    :try_start_44
    invoke-direct {p0, v4, v2, p2}, Lcom/android/server/pm/InstallPackageHelper;->installStubPackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;II)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-virtual {v5, v2, v2, v1}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_4d
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_44 .. :try_end_4d} :catch_4e

    goto :goto_6b

    :catch_4e
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to parse uncompressed system package: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v6, "PackageManager"

    invoke-static {v6, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6b
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_6e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_74
    if-ltz v0, :cond_a2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4, v3}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v4, v5, v2, v1}, Lcom/android/server/pm/PackageSetting;->setEnabled(IILjava/lang/String;)V

    const/4 v5, 0x6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Stub disabled; pkg: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_74

    :cond_a2
    return-void
.end method

.method synthetic lambda$installExistingPackageAsUser$0$com-android-server-pm-InstallPackageHelper(Ljava/lang/String;ILandroid/content/IntentSender;Lcom/android/server/pm/PackageInstalledInfo;)V
    .registers 7

    iget-object v0, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/pm/PackageManagerService;->restorePermissionsAndUpdateRolesForNewUserInstall(Ljava/lang/String;I)V

    if-eqz p3, :cond_e

    iget v0, p4, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mContext:Landroid/content/Context;

    invoke-static {v0, v1, p3}, Lcom/android/server/pm/InstallPackageHelper;->onRestoreComplete(ILandroid/content/Context;Landroid/content/IntentSender;)V

    :cond_e
    return-void
.end method

.method synthetic lambda$processInstallRequests$1$com-android-server-pm-InstallPackageHelper(Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/pm/InstallPackageHelper;->installApexPackagesTraced(Ljava/util/List;)V

    return-void
.end method

.method public prepareSystemPackageCleanUp(Lcom/android/server/utils/WatchedArrayMap;Ljava/util/List;Landroid/util/ArrayMap;[I)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/utils/WatchedArrayMap<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/PackageSetting;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;[I)V"
        }
    .end annotation

    move-object v0, p0

    move-object/from16 v1, p3

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/utils/WatchedArrayMap;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    :goto_9
    if-ltz v2, :cond_f0

    move-object/from16 v4, p1

    invoke-virtual {v4, v2}, Lcom/android/server/utils/WatchedArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v6

    if-nez v6, :cond_21

    move-object/from16 v6, p2

    goto/16 :goto_ec

    :cond_21
    iget-object v6, v0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v6, v12}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v6, v0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v6, v12}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v14

    const/4 v6, 0x5

    if-eqz v13, :cond_8f

    if-eqz v14, :cond_8c

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Expecting better updated system app for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "; removing system app.  Last known codePath="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", versionCode="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getVersionCode()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "; scanned versionCode="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v13}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    iget-object v6, v0, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    invoke-virtual {v6, v13, v3}, Lcom/android/server/pm/RemovePackageHelper;->removePackageLI(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Z)V

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/android/server/pm/PackageSetting;->getPath()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v6, p2

    goto :goto_ec

    :cond_8c
    move-object/from16 v6, p2

    goto :goto_ec

    :cond_8f
    if-nez v14, :cond_c2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "System package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " no longer exists; its data will be wiped"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/server/pm/PackageManagerServiceUtils;->logCriticalInfo(ILjava/lang/String;)V

    invoke-static {}, Lcom/android/server/pm/PackageManagerServiceStub;->get()Lcom/android/server/pm/PackageManagerServiceStub;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/android/server/pm/PackageManagerServiceStub;->removePackageFromSharedUser(Lcom/android/server/pm/PackageSetting;)V

    iget-object v6, v0, Lcom/android/server/pm/InstallPackageHelper;->mRemovePackageHelper:Lcom/android/server/pm/RemovePackageHelper;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v7, v5

    move-object/from16 v8, p4

    invoke-virtual/range {v6 .. v11}, Lcom/android/server/pm/RemovePackageHelper;->removePackageDataLIF(Lcom/android/server/pm/PackageSetting;[ILcom/android/server/pm/PackageRemovedInfo;IZ)V

    move-object/from16 v6, p2

    goto :goto_ec

    :cond_c2
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPath()Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_e7

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPath()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_e7

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v6

    if-nez v6, :cond_d9

    goto :goto_e7

    :cond_d9
    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14}, Lcom/android/server/pm/PackageSetting;->getPath()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v1, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v6, p2

    goto :goto_ec

    :cond_e7
    :goto_e7
    move-object/from16 v6, p2

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_ec
    add-int/lit8 v2, v2, -0x1

    goto/16 :goto_9

    :cond_f0
    move-object/from16 v4, p1

    move-object/from16 v6, p2

    return-void
.end method

.method public processInstallRequests(ZLjava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lcom/android/server/pm/InstallRequest;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/InstallRequest;

    iget-object v4, v3, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget v4, v4, Lcom/android/server/pm/InstallArgs;->mInstallFlags:I

    const/high16 v5, 0x20000

    and-int/2addr v4, v5

    if-eqz v4, :cond_27

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    :cond_27
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2a
    goto :goto_e

    :cond_2b
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_40

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_40

    :cond_38
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Attempted to do a multi package install of both APEXes and APKs"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_40
    :goto_40
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6b

    if-eqz p1, :cond_58

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/server/pm/InstallPackageHelper$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lcom/android/server/pm/InstallPackageHelper$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/pm/InstallPackageHelper;Ljava/util/List;)V

    const-string v4, "installApexPackages"

    invoke-direct {v2, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    goto :goto_6a

    :cond_58
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/InstallRequest;

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v2, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v5, v2, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v5, v5, Lcom/android/server/pm/InstallArgs;->mObserver:Landroid/content/pm/IPackageInstallObserver2;

    invoke-virtual {v3, v4, v5}, Lcom/android/server/pm/PackageManagerService;->notifyInstallObserver(Lcom/android/server/pm/PackageInstalledInfo;Landroid/content/pm/IPackageInstallObserver2;)V

    :goto_6a
    return-void

    :cond_6b
    if-eqz p1, :cond_b1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_71
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/InstallRequest;

    iget-object v4, v3, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v5, v3, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    invoke-virtual {v4, v5}, Lcom/android/server/pm/InstallArgs;->doPreInstall(I)I

    goto :goto_71

    :cond_87
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v2

    :try_start_8c
    invoke-direct {p0, v1}, Lcom/android/server/pm/InstallPackageHelper;->installPackagesTracedLI(Ljava/util/List;)V

    monitor-exit v2
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_ae

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_94
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/InstallRequest;

    iget-object v4, v3, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v5, v3, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v5, v5, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    iget-object v6, v3, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    iget v6, v6, Lcom/android/server/pm/PackageInstalledInfo;->mUid:I

    invoke-virtual {v4, v5, v6}, Lcom/android/server/pm/InstallArgs;->doPostInstall(II)I

    goto :goto_94

    :catchall_ae
    move-exception v3

    :try_start_af
    monitor-exit v2
    :try_end_b0
    .catchall {:try_start_af .. :try_end_b0} :catchall_ae

    throw v3

    :cond_b1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/InstallRequest;

    iget-object v4, v3, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v4, v4, Lcom/android/server/pm/InstallArgs;->mUser:Landroid/os/UserHandle;

    invoke-virtual {v4}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v4

    iget-object v5, v3, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    new-instance v6, Lcom/android/server/pm/PostInstallData;

    iget-object v7, v3, Lcom/android/server/pm/InstallRequest;->mArgs:Lcom/android/server/pm/InstallArgs;

    iget-object v8, v3, Lcom/android/server/pm/InstallRequest;->mInstallResult:Lcom/android/server/pm/PackageInstalledInfo;

    const/4 v9, 0x0

    invoke-direct {v6, v7, v8, v9}, Lcom/android/server/pm/PostInstallData;-><init>(Lcom/android/server/pm/InstallArgs;Lcom/android/server/pm/PackageInstalledInfo;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v4, v5, v6}, Lcom/android/server/pm/InstallPackageHelper;->restoreAndPostInstall(ILcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/PostInstallData;)V

    goto :goto_b5

    :cond_d9
    return-void
.end method

.method public restoreAndPostInstall(ILcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/PostInstallData;)V
    .registers 12

    sget-boolean v0, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    const-string v1, "PackageManager"

    if-eqz v0, :cond_29

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "restoreAndPostInstall userId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " package="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_29
    iget-object v0, p2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_37

    iget-object v0, p2, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v0, v0, Lcom/android/server/pm/PackageRemovedInfo;->mRemovedPackage:Ljava/lang/String;

    if-eqz v0, :cond_37

    move v0, v3

    goto :goto_38

    :cond_37
    move v0, v2

    :goto_38
    if-nez v0, :cond_40

    iget-object v4, p2, Lcom/android/server/pm/PackageInstalledInfo;->mPkg:Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    if-eqz v4, :cond_40

    move v4, v3

    goto :goto_41

    :cond_40
    move v4, v2

    :goto_41
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v5, v5, Lcom/android/server/pm/PackageManagerService;->mNextInstallToken:I

    if-gez v5, :cond_4b

    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iput v3, v5, Lcom/android/server/pm/PackageManagerService;->mNextInstallToken:I

    :cond_4b
    iget-object v5, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget v6, v5, Lcom/android/server/pm/PackageManagerService;->mNextInstallToken:I

    add-int/lit8 v7, v6, 0x1

    iput v7, v5, Lcom/android/server/pm/PackageManagerService;->mNextInstallToken:I

    move v5, v6

    if-eqz p3, :cond_5e

    iget-object v6, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v6, v6, Lcom/android/server/pm/PackageManagerService;->mRunningInstalls:Landroid/util/SparseArray;

    invoke-virtual {v6, v5, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_78

    :cond_5e
    sget-boolean v6, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v6, :cond_78

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "No post-install required for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_78
    :goto_78
    sget-boolean v6, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v6, :cond_92

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "+ starting restore round-trip "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_92
    iget v6, p2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    if-ne v6, v3, :cond_a5

    if-eqz v4, :cond_a5

    iget-object v6, p2, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    if-eqz v6, :cond_a1

    iget-object v6, p2, Lcom/android/server/pm/PackageInstalledInfo;->mFreezer:Lcom/android/server/pm/PackageFreezer;

    invoke-virtual {v6}, Lcom/android/server/pm/PackageFreezer;->close()V

    :cond_a1
    invoke-direct {p0, p1, v5, p2}, Lcom/android/server/pm/InstallPackageHelper;->performBackupManagerRestore(IILcom/android/server/pm/PackageInstalledInfo;)Z

    move-result v4

    :cond_a5
    iget v6, p2, Lcom/android/server/pm/PackageInstalledInfo;->mReturnCode:I

    if-ne v6, v3, :cond_b1

    if-nez v4, :cond_b1

    if-eqz v0, :cond_b1

    invoke-direct {p0, p1, v5, p2, p3}, Lcom/android/server/pm/InstallPackageHelper;->performRollbackManagerRestore(IILcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/PostInstallData;)Z

    move-result v4

    :cond_b1
    if-nez v4, :cond_e7

    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_INSTALL:Z

    if-eqz v3, :cond_cd

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No restore - queue post-install for "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_cd
    const-wide/32 v6, 0x40000

    const-string/jumbo v1, "postInstall"

    invoke-static {v6, v7, v1, v5}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    const/16 v3, 0x9

    invoke-virtual {v1, v3, v5, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_e7
    return-void
.end method

.method public restoreDisabledSystemPackageLIF(Lcom/android/server/pm/DeletePackageAction;[IZ)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/SystemDeleteException;
        }
    .end annotation

    iget-object v0, p1, Lcom/android/server/pm/DeletePackageAction;->mDeletingPs:Lcom/android/server/pm/PackageSetting;

    iget-object v1, p1, Lcom/android/server/pm/DeletePackageAction;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    iget-object v2, p1, Lcom/android/server/pm/DeletePackageAction;->mDisabledPs:Lcom/android/server/pm/PackageSetting;

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v3

    :try_start_b
    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v5

    invoke-interface {v5}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/pm/Settings;->enableSystemPackageLPw(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    invoke-static {v0}, Lcom/android/server/pm/PackageManagerServiceUtils;->removeNativeBinariesLI(Lcom/android/server/pm/PackageSetting;)V

    monitor-exit v3
    :try_end_1e
    .catchall {:try_start_b .. :try_end_1e} :catchall_b3

    sget-boolean v3, Lcom/android/server/pm/PackageManagerService;->DEBUG_REMOVE:Z

    if-eqz v3, :cond_3a

    const-string v3, "PackageManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Re-installing system package: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3a
    :try_start_3a
    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mInstallLock:Ljava/lang/Object;

    monitor-enter v3
    :try_end_3f
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_3a .. :try_end_3f} :catch_6a
    .catchall {:try_start_3a .. :try_end_3f} :catchall_68

    if-nez v1, :cond_43

    const/4 v4, 0x0

    goto :goto_45

    :cond_43
    :try_start_43
    iget-object v4, v1, Lcom/android/server/pm/PackageRemovedInfo;->mOrigUsers:[I

    :goto_45
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPathString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, p2, v4, p3}, Lcom/android/server/pm/InstallPackageHelper;->installPackageFromSystemLIF(Ljava/lang/String;[I[IZ)V

    monitor-exit v3
    :try_end_4d
    .catchall {:try_start_43 .. :try_end_4d} :catchall_65

    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isStub()Z

    move-result v3

    if-eqz v3, :cond_64

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v3

    :try_start_5c
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/pm/InstallPackageHelper;->disableStubPackage(Lcom/android/server/pm/DeletePackageAction;Lcom/android/server/pm/PackageSetting;[I)V

    monitor-exit v3

    goto :goto_64

    :catchall_61
    move-exception v4

    monitor-exit v3
    :try_end_63
    .catchall {:try_start_5c .. :try_end_63} :catchall_61

    throw v4

    :cond_64
    :goto_64
    return-void

    :catchall_65
    move-exception v4

    :try_start_66
    monitor-exit v3
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_65

    :try_start_67
    throw v4
    :try_end_68
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_67 .. :try_end_68} :catch_6a
    .catchall {:try_start_67 .. :try_end_68} :catchall_68

    :catchall_68
    move-exception v3

    goto :goto_9b

    :catch_6a
    move-exception v3

    :try_start_6b
    const-string v4, "PackageManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to restore system package:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Lcom/android/server/pm/SystemDeleteException;

    invoke-direct {v4, v3}, Lcom/android/server/pm/SystemDeleteException;-><init>(Lcom/android/server/pm/PackageManagerException;)V

    throw v4
    :try_end_9b
    .catchall {:try_start_6b .. :try_end_9b} :catchall_68

    :goto_9b
    invoke-virtual {v2}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    invoke-interface {v4}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isStub()Z

    move-result v4

    if-eqz v4, :cond_b2

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v4

    :try_start_aa
    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/pm/InstallPackageHelper;->disableStubPackage(Lcom/android/server/pm/DeletePackageAction;Lcom/android/server/pm/PackageSetting;[I)V

    monitor-exit v4

    goto :goto_b2

    :catchall_af
    move-exception v3

    monitor-exit v4
    :try_end_b1
    .catchall {:try_start_aa .. :try_end_b1} :catchall_af

    throw v3

    :cond_b2
    :goto_b2
    throw v3

    :catchall_b3
    move-exception v4

    :try_start_b4
    monitor-exit v3
    :try_end_b5
    .catchall {:try_start_b4 .. :try_end_b5} :catchall_b3

    throw v4
.end method

.method public scanSystemPackageTracedLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/PackageManagerException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "scanPackage ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-wide/32 v1, 0x40000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    :try_start_24
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->scanSystemPackageLI(Ljava/io/File;IILandroid/os/UserHandle;)Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v0
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_2c

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    return-object v0

    :catchall_2c
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    throw v0
.end method

.method public sendPendingBroadcasts()V
    .registers 16

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v1

    :try_start_6
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {v2}, Lcom/android/server/pm/PendingPackageBroadcasts;->copiedMap()Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_13
    if-ge v4, v3, :cond_23

    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    add-int/2addr v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_13

    :cond_23
    if-nez v0, :cond_27

    monitor-exit v1

    return-void

    :cond_27
    new-array v4, v0, [Ljava/lang/String;

    new-array v5, v0, [Ljava/util/ArrayList;

    new-array v6, v0, [I

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_2f
    if-ge v8, v3, :cond_74

    invoke-virtual {v2, v8}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    nop

    invoke-virtual {v2, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/ArrayMap;

    invoke-static {v10}, Lcom/android/internal/util/CollectionUtils;->size(Ljava/util/Map;)I

    move-result v11

    const/4 v12, 0x0

    :goto_41
    if-ge v12, v11, :cond_71

    invoke-virtual {v10, v12}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    aput-object v13, v4, v7

    invoke-virtual {v10, v12}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/ArrayList;

    aput-object v13, v5, v7

    iget-object v13, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v13, v13, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    aget-object v14, v4, v7

    invoke-virtual {v13, v14}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v13

    if-eqz v13, :cond_68

    invoke-virtual {v13}, Lcom/android/server/pm/PackageSetting;->getAppId()I

    move-result v14

    invoke-static {v9, v14}, Landroid/os/UserHandle;->getUid(II)I

    move-result v14

    goto :goto_69

    :cond_68
    const/4 v14, -0x1

    :goto_69
    aput v14, v6, v7

    nop

    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v12, v12, 0x1

    goto :goto_41

    :cond_71
    add-int/lit8 v8, v8, 0x1

    goto :goto_2f

    :cond_74
    move v0, v7

    iget-object v8, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v8, v8, Lcom/android/server/pm/PackageManagerService;->mPendingBroadcasts:Lcom/android/server/pm/PendingPackageBroadcasts;

    invoke-virtual {v8}, Lcom/android/server/pm/PendingPackageBroadcasts;->clear()V

    monitor-exit v1
    :try_end_7d
    .catchall {:try_start_6 .. :try_end_7d} :catchall_98

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    invoke-virtual {v1}, Lcom/android/server/pm/PackageManagerService;->snapshotComputer()Lcom/android/server/pm/Computer;

    move-result-object v1

    const/4 v2, 0x0

    :goto_84
    if-ge v2, v0, :cond_97

    iget-object v7, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    aget-object v9, v4, v2

    const/4 v10, 0x1

    aget-object v11, v5, v2

    aget v12, v6, v2

    const/4 v13, 0x0

    move-object v8, v1

    invoke-virtual/range {v7 .. v13}, Lcom/android/server/pm/PackageManagerService;->sendPackageChangedBroadcast(Lcom/android/server/pm/Computer;Ljava/lang/String;ZLjava/util/ArrayList;ILjava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_84

    :cond_97
    return-void

    :catchall_98
    move-exception v2

    :try_start_99
    monitor-exit v1
    :try_end_9a
    .catchall {:try_start_99 .. :try_end_9a} :catchall_98

    throw v2
.end method

.method verifyReplacingVersionCode(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageInfoLite;",
            "JI)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/high16 v0, 0x20000

    and-int/2addr v0, p4

    if-eqz v0, :cond_a

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/pm/InstallPackageHelper;->verifyReplacingVersionCodeForApex(Landroid/content/pm/PackageInfoLite;JI)Landroid/util/Pair;

    move-result-object v0

    return-object v0

    :cond_a
    iget-object v0, p1, Landroid/content/pm/PackageInfoLite;->packageName:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v1, v1, Lcom/android/server/pm/PackageManagerService;->mLock:Lcom/android/server/pm/PackageManagerTracedLock;

    monitor-enter v1

    :try_start_11
    iget-object v2, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v2, v2, Lcom/android/server/pm/PackageManagerService;->mPackages:Lcom/android/server/utils/WatchedArrayMap;

    invoke-virtual {v2, v0}, Lcom/android/server/utils/WatchedArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    iget-object v3, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v3, v3, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v3, v0}, Lcom/android/server/pm/Settings;->getPackageLPr(Ljava/lang/String;)Lcom/android/server/pm/PackageSetting;

    move-result-object v3

    if-nez v2, :cond_2c

    if-eqz v3, :cond_2c

    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v4

    move-object v2, v4

    :cond_2c
    const-wide/16 v4, -0x1

    cmp-long v4, p2, v4

    if-eqz v4, :cond_98

    const/16 v4, -0x79

    if-nez v2, :cond_5f

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Required installed version code was "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " but package is not installed"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    monitor-exit v1

    return-object v4

    :cond_5f
    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v5

    cmp-long v5, v5, p2

    if-eqz v5, :cond_98

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Required installed version code was "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " but actual installed version is "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getLongVersionCode()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "PackageManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v4

    monitor-exit v1

    return-object v4

    :cond_98
    if-eqz v2, :cond_12f

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSdkLibrary()Z

    move-result v4

    if-nez v4, :cond_12f

    nop

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isDebuggable()Z

    move-result v4

    invoke-static {p4, v4}, Lcom/android/server/pm/PackageManagerServiceUtils;->isDowngradePermitted(IZ)Z

    move-result v4
    :try_end_a9
    .catchall {:try_start_11 .. :try_end_a9} :catchall_13b

    const/16 v5, -0x19

    if-nez v4, :cond_da

    :try_start_ad
    invoke-static {v2, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->checkDowngrade(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Landroid/content/pm/PackageInfoLite;)V
    :try_end_b0
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_ad .. :try_end_b0} :catch_b2
    .catchall {:try_start_ad .. :try_end_b0} :catchall_13b

    goto/16 :goto_12f

    :catch_b2
    move-exception v4

    :try_start_b3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Downgrade detected: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PackageManager"

    invoke-static {v7, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    monitor-exit v1

    return-object v5

    :cond_da
    invoke-virtual {v3}, Lcom/android/server/pm/PackageSetting;->isSystem()Z

    move-result v4

    if-eqz v4, :cond_12f

    iget-object v4, p0, Lcom/android/server/pm/InstallPackageHelper;->mPm:Lcom/android/server/pm/PackageManagerService;

    iget-object v4, v4, Lcom/android/server/pm/PackageManagerService;->mSettings:Lcom/android/server/pm/Settings;

    invoke-virtual {v4, v3}, Lcom/android/server/pm/Settings;->getDisabledSystemPkgLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/PackageSetting;

    move-result-object v4

    if-eqz v4, :cond_ef

    invoke-virtual {v4}, Lcom/android/server/pm/PackageSetting;->getPkg()Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    move-result-object v6

    move-object v2, v6

    :cond_ef
    sget-boolean v6, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-nez v6, :cond_12f

    invoke-interface {v2}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isDebuggable()Z

    move-result v6
    :try_end_f7
    .catchall {:try_start_b3 .. :try_end_f7} :catchall_13b

    if-nez v6, :cond_12f

    :try_start_f9
    invoke-static {v2, p1}, Lcom/android/server/pm/PackageManagerServiceUtils;->checkDowngrade(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Landroid/content/pm/PackageInfoLite;)V
    :try_end_fc
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_f9 .. :try_end_fc} :catch_fd
    .catchall {:try_start_f9 .. :try_end_fc} :catchall_13b

    goto :goto_12f

    :catch_fd
    move-exception v6

    :try_start_fe
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "System app: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " cannot be downgraded to older than its preloaded version on the system image. "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "PackageManager"

    invoke-static {v8, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    nop

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    monitor-exit v1

    return-object v5

    :cond_12f
    :goto_12f
    monitor-exit v1
    :try_end_130
    .catchall {:try_start_fe .. :try_end_130} :catchall_13b

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    return-object v1

    :catchall_13b
    move-exception v2

    :try_start_13c
    monitor-exit v1
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_13b

    throw v2
.end method
