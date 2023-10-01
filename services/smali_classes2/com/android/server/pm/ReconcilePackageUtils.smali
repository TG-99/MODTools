.class final Lcom/android/server/pm/ReconcilePackageUtils;
.super Ljava/lang/Object;
.source "ReconcilePackageUtils.java"


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isCompatSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z
    .registers 3

    iget v0, p0, Lcom/android/server/pm/Settings$VersionInfo;->databaseVersion:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public static isRecoverSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z
    .registers 3

    iget v0, p0, Lcom/android/server/pm/Settings$VersionInfo;->databaseVersion:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    return v0
.end method

.method public static reconcilePackages(Lcom/android/server/pm/ReconcileRequest;Lcom/android/server/pm/SharedLibrariesImpl;Lcom/android/server/pm/KeySetManagerService;Lcom/android/server/pm/Settings;)Ljava/util/Map;
    .registers 45
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/pm/ReconcileRequest;",
            "Lcom/android/server/pm/SharedLibrariesImpl;",
            "Lcom/android/server/pm/KeySetManagerService;",
            "Lcom/android/server/pm/Settings;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/server/pm/ReconciledPackage;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/server/pm/ReconcileFailure;
        }
    .end annotation

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object/from16 v15, p2

    iget-object v12, v13, Lcom/android/server/pm/ReconcileRequest;->mScannedPackages:Ljava/util/Map;

    new-instance v0, Landroid/util/ArrayMap;

    invoke-interface {v12}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v11, v0

    new-instance v0, Landroid/util/ArrayMap;

    iget-object v1, v13, Lcom/android/server/pm/ReconcileRequest;->mAllPackages:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-interface {v12}, Ljava/util/Map;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    move-object v10, v0

    iget-object v0, v13, Lcom/android/server/pm/ReconcileRequest;->mAllPackages:Ljava/util/Map;

    invoke-virtual {v10, v0}, Landroid/util/ArrayMap;->putAll(Ljava/util/Map;)V

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    move-object v9, v0

    invoke-interface {v12}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_36
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3bb

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/String;

    invoke-interface {v12, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/server/pm/ScanResult;

    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    invoke-virtual {v0}, Lcom/android/server/pm/PackageSetting;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v1, v1, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    invoke-virtual {v10, v0, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    invoke-virtual {v14, v7}, Lcom/android/server/pm/SharedLibrariesImpl;->getAllowedSharedLibInfos(Lcom/android/server/pm/ScanResult;)Ljava/util/List;

    move-result-object v17

    if-eqz v17, :cond_98

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_62
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/SharedLibraryInfo;

    invoke-static {v9, v1}, Lcom/android/server/pm/SharedLibraryUtils;->addSharedLibraryToPackageVersionMap(Ljava/util/Map;Landroid/content/pm/SharedLibraryInfo;)Z

    move-result v2

    if-eqz v2, :cond_75

    goto :goto_62

    :cond_75
    new-instance v0, Lcom/android/server/pm/ReconcileFailure;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Shared Library "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/pm/SharedLibraryInfo;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is being installed twice in this set!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/server/pm/ReconcileFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_98
    iget-object v0, v13, Lcom/android/server/pm/ReconcileRequest;->mInstallArgs:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/server/pm/InstallArgs;

    iget-object v0, v13, Lcom/android/server/pm/ReconcileRequest;->mInstallResults:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/android/server/pm/PackageInstalledInfo;

    iget-object v0, v13, Lcom/android/server/pm/ReconcileRequest;->mPreparedPackages:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/android/server/pm/PrepareResult;

    const/4 v0, 0x1

    if-eqz v6, :cond_b8

    move v2, v0

    goto :goto_b9

    :cond_b8
    const/4 v2, 0x0

    :goto_b9
    move/from16 v18, v2

    if-eqz v18, :cond_e1

    if-eqz v5, :cond_c2

    if-eqz v4, :cond_c2

    goto :goto_e1

    :cond_c2
    new-instance v0, Lcom/android/server/pm/ReconcileFailure;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Reconcile arguments are not balanced for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/pm/ReconcileFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e1
    :goto_e1
    const/4 v2, 0x0

    if-eqz v18, :cond_135

    iget-boolean v3, v4, Lcom/android/server/pm/PrepareResult;->mReplace:Z

    if-eqz v3, :cond_135

    iget-boolean v3, v4, Lcom/android/server/pm/PrepareResult;->mSystem:Z

    if-nez v3, :cond_135

    iget-object v3, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget v3, v3, Lcom/android/server/pm/ScanRequest;->mScanFlags:I

    and-int/lit16 v3, v3, 0x400

    if-nez v3, :cond_f6

    move v3, v0

    goto :goto_f7

    :cond_f6
    const/4 v3, 0x0

    :goto_f7
    nop

    if-eqz v3, :cond_fd

    const/16 v19, 0x0

    goto :goto_ff

    :cond_fd
    const/16 v19, 0x8

    :goto_ff
    or-int/lit8 v1, v19, 0x1

    iget-object v0, v5, Lcom/android/server/pm/PackageInstalledInfo;->mRemovedInfo:Lcom/android/server/pm/PackageRemovedInfo;

    move/from16 v21, v3

    iget-object v3, v4, Lcom/android/server/pm/PrepareResult;->mOriginalPs:Lcom/android/server/pm/PackageSetting;

    move-object/from16 v22, v5

    iget-object v5, v4, Lcom/android/server/pm/PrepareResult;->mDisabledPs:Lcom/android/server/pm/PackageSetting;

    invoke-static {v0, v3, v5, v1, v2}, Lcom/android/server/pm/DeletePackageHelper;->mayDeletePackageLocked(Lcom/android/server/pm/PackageRemovedInfo;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageSetting;ILandroid/os/UserHandle;)Lcom/android/server/pm/DeletePackageAction;

    move-result-object v0

    if-eqz v0, :cond_114

    move-object/from16 v21, v0

    goto :goto_13a

    :cond_114
    new-instance v2, Lcom/android/server/pm/ReconcileFailure;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "May not delete "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " to replace"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/16 v5, -0xa

    invoke-direct {v2, v5, v3}, Lcom/android/server/pm/ReconcileFailure;-><init>(ILjava/lang/String;)V

    throw v2

    :cond_135
    move-object/from16 v22, v5

    const/4 v0, 0x0

    move-object/from16 v21, v0

    :goto_13a
    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget v5, v0, Lcom/android/server/pm/ScanRequest;->mScanFlags:I

    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget v3, v0, Lcom/android/server/pm/ScanRequest;->mParseFlags:I

    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v1, v0, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;

    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    move-object/from16 v30, v12

    iget-object v12, v0, Lcom/android/server/pm/ScanRequest;->mDisabledPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mStaticSharedLibraryInfo:Landroid/content/pm/SharedLibraryInfo;

    if-nez v0, :cond_151

    goto :goto_155

    :cond_151
    invoke-virtual {v14, v7}, Lcom/android/server/pm/SharedLibrariesImpl;->getStaticSharedLibLatestVersionSetting(Lcom/android/server/pm/ScanResult;)Lcom/android/server/pm/PackageSetting;

    move-result-object v2

    :goto_155
    move-object/from16 v31, v2

    if-eqz v4, :cond_15e

    if-eqz v31, :cond_15e

    move-object/from16 v0, v31

    goto :goto_160

    :cond_15e
    iget-object v0, v7, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    :goto_160
    move-object v2, v0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    move-object/from16 v14, p3

    move-object/from16 v35, v11

    invoke-virtual {v14, v2}, Lcom/android/server/pm/Settings;->getSharedUserSettingLPr(Lcom/android/server/pm/PackageSetting;)Lcom/android/server/pm/SharedUserSetting;

    move-result-object v11

    invoke-virtual {v15, v2, v11, v5}, Lcom/android/server/pm/KeySetManagerService;->shouldCheckUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/SharedUserApi;I)Z

    move-result v0

    move-object/from16 v36, v4

    const-string v4, " signature changed; retaining data."

    move/from16 v37, v5

    const-string v5, "System package "

    move-object/from16 v38, v9

    const/4 v9, 0x5

    if-eqz v0, :cond_1d5

    invoke-virtual {v15, v2, v1}, Lcom/android/server/pm/KeySetManagerService;->checkUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/parsing/pkg/AndroidPackage;)Z

    move-result v0

    if-eqz v0, :cond_187

    goto :goto_1a7

    :cond_187
    and-int/lit8 v0, v3, 0x10

    if-eqz v0, :cond_1b1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/android/server/pm/PackageManagerService;->reportSettingsProblem(ILjava/lang/String;)V

    :goto_1a7
    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v0

    move-object/from16 v23, v2

    move-object/from16 v39, v10

    goto/16 :goto_364

    :cond_1b1
    new-instance v0, Lcom/android/server/pm/ReconcileFailure;

    const/4 v4, -0x7

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Package "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " upgrade keys do not match the previously installed version"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lcom/android/server/pm/ReconcileFailure;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_1d5
    :try_start_1d5
    iget-object v0, v13, Lcom/android/server/pm/ReconcileRequest;->mVersionInfos:Ljava/util/Map;

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/pm/Settings$VersionInfo;

    invoke-static {v0}, Lcom/android/server/pm/ReconcilePackageUtils;->isCompatSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z

    move-result v27

    invoke-static {v0}, Lcom/android/server/pm/ReconcilePackageUtils;->isRecoverSignatureUpdateNeeded(Lcom/android/server/pm/Settings$VersionInfo;)Z

    move-result v28
    :try_end_1e5
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_1d5 .. :try_end_1e5} :catch_2bc
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d5 .. :try_end_1e5} :catch_2af

    if-eqz v6, :cond_1ff

    :try_start_1e7
    iget v9, v6, Lcom/android/server/pm/InstallArgs;->mInstallReason:I
    :try_end_1e9
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_1e7 .. :try_end_1e9} :catch_1f8
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1e7 .. :try_end_1e9} :catch_1f1

    move-object/from16 v39, v10

    const/4 v10, 0x5

    if-ne v9, v10, :cond_201

    const/16 v29, 0x1

    goto :goto_203

    :catch_1f1
    move-exception v0

    move-object/from16 v39, v10

    move-object/from16 v23, v2

    goto/16 :goto_2b4

    :catch_1f8
    move-exception v0

    move-object/from16 v39, v10

    move-object/from16 v23, v2

    goto/16 :goto_2c1

    :cond_1ff
    move-object/from16 v39, v10

    :cond_201
    const/16 v29, 0x0

    :goto_203
    nop

    :try_start_204
    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v26

    move-object/from16 v23, v2

    move-object/from16 v24, v11

    move-object/from16 v25, v12

    invoke-static/range {v23 .. v29}, Lcom/android/server/pm/PackageManagerServiceUtils;->verifySignatures(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/PackageSetting;Landroid/content/pm/SigningDetails;ZZZ)Z

    move-result v9

    if-eqz v9, :cond_217

    const/4 v10, 0x1

    move/from16 v32, v10

    :cond_217
    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v10
    :try_end_21b
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_204 .. :try_end_21b} :catch_2ab
    .catch Ljava/lang/IllegalArgumentException; {:try_start_204 .. :try_end_21b} :catch_2a7

    if-eqz v11, :cond_29e

    move-object/from16 v19, v0

    :try_start_21f
    iget-object v0, v11, Lcom/android/server/pm/SharedUserSetting;->signatures:Lcom/android/server/pm/PackageSignatures;

    iget-object v0, v0, Lcom/android/server/pm/PackageSignatures;->mSigningDetails:Landroid/content/pm/SigningDetails;

    invoke-virtual {v0, v10}, Landroid/content/pm/SigningDetails;->mergeLineageWith(Landroid/content/pm/SigningDetails;)Landroid/content/pm/SigningDetails;

    move-result-object v23
    :try_end_227
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_21f .. :try_end_227} :catch_298
    .catch Ljava/lang/IllegalArgumentException; {:try_start_21f .. :try_end_227} :catch_292

    move-object/from16 v24, v23

    move-object/from16 v23, v2

    move-object/from16 v2, v24

    if-eq v2, v0, :cond_27b

    :try_start_22f
    invoke-virtual {v11}, Lcom/android/server/pm/SharedUserSetting;->getPackages()Ljava/util/List;

    move-result-object v24

    invoke-interface/range {v24 .. v24}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_237
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v25

    if-eqz v25, :cond_270

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Lcom/android/server/pm/parsing/pkg/AndroidPackage;

    invoke-interface/range {v25 .. v25}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v26

    if-eqz v26, :cond_267

    move-object/from16 v26, v0

    invoke-interface/range {v25 .. v25}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getPackageName()Ljava/lang/String;

    move-result-object v0

    move/from16 v40, v9

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26b

    nop

    invoke-interface/range {v25 .. v25}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v0

    const/4 v9, 0x2

    invoke-virtual {v2, v0, v9}, Landroid/content/pm/SigningDetails;->mergeLineageWith(Landroid/content/pm/SigningDetails;I)Landroid/content/pm/SigningDetails;

    move-result-object v0

    move-object v2, v0

    goto :goto_26b

    :cond_267
    move-object/from16 v26, v0

    move/from16 v40, v9

    :cond_26b
    :goto_26b
    move-object/from16 v0, v26

    move/from16 v9, v40

    goto :goto_237

    :cond_270
    move-object/from16 v26, v0

    move/from16 v40, v9

    iget-object v0, v11, Lcom/android/server/pm/SharedUserSetting;->signatures:Lcom/android/server/pm/PackageSignatures;

    iput-object v2, v0, Lcom/android/server/pm/PackageSignatures;->mSigningDetails:Landroid/content/pm/SigningDetails;

    move-object/from16 v24, v2

    goto :goto_281

    :cond_27b
    move-object/from16 v26, v0

    move/from16 v40, v9

    move-object/from16 v24, v2

    :goto_281
    iget-object v0, v11, Lcom/android/server/pm/SharedUserSetting;->signaturesChanged:Ljava/lang/Boolean;

    if-nez v0, :cond_2a4

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v0, v11, Lcom/android/server/pm/SharedUserSetting;->signaturesChanged:Ljava/lang/Boolean;
    :try_end_289
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_22f .. :try_end_289} :catch_28e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22f .. :try_end_289} :catch_28a

    goto :goto_2a4

    :catch_28a
    move-exception v0

    move-object/from16 v34, v10

    goto :goto_2b4

    :catch_28e
    move-exception v0

    move-object/from16 v34, v10

    goto :goto_2c1

    :catch_292
    move-exception v0

    move-object/from16 v23, v2

    move-object/from16 v34, v10

    goto :goto_2b4

    :catch_298
    move-exception v0

    move-object/from16 v23, v2

    move-object/from16 v34, v10

    goto :goto_2c1

    :cond_29e
    move-object/from16 v19, v0

    move-object/from16 v23, v2

    move/from16 v40, v9

    :cond_2a4
    :goto_2a4
    move-object v0, v10

    goto/16 :goto_364

    :catch_2a7
    move-exception v0

    move-object/from16 v23, v2

    goto :goto_2b4

    :catch_2ab
    move-exception v0

    move-object/from16 v23, v2

    goto :goto_2c1

    :catch_2af
    move-exception v0

    move-object/from16 v23, v2

    move-object/from16 v39, v10

    :goto_2b4
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v4, "Signing certificates comparison made on incomparable signing details but somehow passed verifySignatures!"

    invoke-direct {v2, v4, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catch_2bc
    move-exception v0

    move-object/from16 v23, v2

    move-object/from16 v39, v10

    :goto_2c1
    and-int/lit8 v2, v3, 0x10

    if-eqz v2, :cond_3b3

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v2

    if-eqz v11, :cond_343

    iget-object v9, v11, Lcom/android/server/pm/SharedUserSetting;->signaturesChanged:Ljava/lang/Boolean;

    if-eqz v9, :cond_331

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/AndroidPackage;->isSignedWithPlatformKey()Z

    move-result v9

    if-nez v9, :cond_331

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v9

    invoke-virtual {v11}, Lcom/android/server/pm/SharedUserSetting;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/android/server/pm/PackageManagerServiceUtils;->canJoinSharedUserId(Landroid/content/pm/SigningDetails;Landroid/content/pm/SigningDetails;)Z

    move-result v9

    if-nez v9, :cond_331

    const-string/jumbo v4, "ro.product.first_api_level"

    const/4 v5, 0x0

    invoke-static {v4, v5}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v5, 0x1d

    if-gt v4, v5, :cond_30a

    new-instance v4, Lcom/android/server/pm/ReconcileFailure;

    const/16 v5, -0x68

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Signature mismatch for shared user: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v5, v9}, Lcom/android/server/pm/ReconcileFailure;-><init>(ILjava/lang/String;)V

    throw v4

    :cond_30a
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Signature mismatch on system package "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, " for shared user "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_331
    const/4 v9, 0x1

    iget-object v10, v11, Lcom/android/server/pm/SharedUserSetting;->signatures:Lcom/android/server/pm/PackageSignatures;

    move-object/from16 v19, v2

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getSigningDetails()Landroid/content/pm/SigningDetails;

    move-result-object v2

    iput-object v2, v10, Lcom/android/server/pm/PackageSignatures;->mSigningDetails:Landroid/content/pm/SigningDetails;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v2, v11, Lcom/android/server/pm/SharedUserSetting;->signaturesChanged:Ljava/lang/Boolean;

    move/from16 v33, v9

    goto :goto_345

    :cond_343
    move-object/from16 v19, v2

    :goto_345
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Lcom/android/server/pm/parsing/pkg/ParsedPackage;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x5

    invoke-static {v4, v2}, Lcom/android/server/pm/PackageManagerService;->reportSettingsProblem(ILjava/lang/String;)V

    move-object/from16 v0, v19

    :goto_364
    new-instance v10, Lcom/android/server/pm/ReconciledPackage;

    iget-object v4, v7, Lcom/android/server/pm/ScanResult;->mPkgSetting:Lcom/android/server/pm/PackageSetting;

    iget-object v2, v13, Lcom/android/server/pm/ReconcileRequest;->mPreparedPackages:Ljava/util/Map;

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/android/server/pm/PrepareResult;

    move-object/from16 v19, v1

    move-object v1, v10

    move-object/from16 v20, v23

    move-object/from16 v2, p0

    move/from16 v23, v3

    move-object v3, v6

    move-object/from16 v24, v36

    move/from16 v25, v37

    move-object/from16 v5, v22

    move-object/from16 v26, v6

    move-object v6, v9

    move-object/from16 v27, v7

    move-object v9, v8

    move-object/from16 v8, v21

    move-object v14, v9

    move-object/from16 v13, v38

    move-object/from16 v9, v17

    move-object/from16 v15, v39

    move-object v13, v10

    move-object v10, v0

    move-object/from16 v28, v11

    move-object/from16 v15, v35

    move/from16 v11, v33

    move-object/from16 v29, v30

    move-object/from16 v30, v12

    move/from16 v12, v32

    invoke-direct/range {v1 .. v12}, Lcom/android/server/pm/ReconciledPackage;-><init>(Lcom/android/server/pm/ReconcileRequest;Lcom/android/server/pm/InstallArgs;Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/PackageInstalledInfo;Lcom/android/server/pm/PrepareResult;Lcom/android/server/pm/ScanResult;Lcom/android/server/pm/DeletePackageAction;Ljava/util/List;Landroid/content/pm/SigningDetails;ZZ)V

    invoke-interface {v15, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move-object v11, v15

    move-object/from16 v12, v29

    move-object/from16 v9, v38

    move-object/from16 v10, v39

    move-object/from16 v15, p2

    goto/16 :goto_36

    :cond_3b3
    move-object/from16 v19, v1

    new-instance v1, Lcom/android/server/pm/ReconcileFailure;

    invoke-direct {v1, v0}, Lcom/android/server/pm/ReconcileFailure;-><init>(Lcom/android/server/pm/PackageManagerException;)V

    throw v1

    :cond_3bb
    move-object/from16 v38, v9

    move-object/from16 v39, v10

    move-object v15, v11

    move-object/from16 v29, v12

    invoke-interface/range {v29 .. v29}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3ca
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    move-object/from16 v2, v29

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/pm/ScanResult;

    iget-object v4, v3, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget v4, v4, Lcom/android/server/pm/ScanRequest;->mScanFlags:I

    and-int/lit8 v4, v4, 0x10

    if-nez v4, :cond_424

    iget-object v4, v3, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget v4, v4, Lcom/android/server/pm/ScanRequest;->mParseFlags:I

    and-int/lit8 v4, v4, 0x10

    if-eqz v4, :cond_3f1

    move-object/from16 v29, v2

    goto :goto_3ca

    :cond_3f1
    :try_start_3f1
    invoke-interface {v15, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/pm/ReconciledPackage;

    iget-object v5, v3, Lcom/android/server/pm/ScanResult;->mRequest:Lcom/android/server/pm/ScanRequest;

    iget-object v5, v5, Lcom/android/server/pm/ScanRequest;->mParsedPackage:Lcom/android/server/pm/parsing/pkg/ParsedPackage;
    :try_end_3fb
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_3f1 .. :try_end_3fb} :catch_411

    move-object/from16 v6, p1

    move-object/from16 v8, v38

    move-object/from16 v7, v39

    :try_start_401
    invoke-virtual {v6, v5, v7, v8}, Lcom/android/server/pm/SharedLibrariesImpl;->collectSharedLibraryInfos(Lcom/android/server/pm/parsing/pkg/AndroidPackage;Ljava/util/Map;Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object v5

    iput-object v5, v4, Lcom/android/server/pm/ReconciledPackage;->mCollectedSharedLibraryInfos:Ljava/util/ArrayList;
    :try_end_407
    .catch Lcom/android/server/pm/PackageManagerException; {:try_start_401 .. :try_end_407} :catch_40f

    nop

    move-object/from16 v29, v2

    move-object/from16 v39, v7

    move-object/from16 v38, v8

    goto :goto_3ca

    :catch_40f
    move-exception v0

    goto :goto_418

    :catch_411
    move-exception v0

    move-object/from16 v6, p1

    move-object/from16 v8, v38

    move-object/from16 v7, v39

    :goto_418
    new-instance v4, Lcom/android/server/pm/ReconcileFailure;

    iget v5, v0, Lcom/android/server/pm/PackageManagerException;->error:I

    invoke-virtual {v0}, Lcom/android/server/pm/PackageManagerException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v4, v5, v9}, Lcom/android/server/pm/ReconcileFailure;-><init>(ILjava/lang/String;)V

    throw v4

    :cond_424
    move-object/from16 v6, p1

    move-object/from16 v8, v38

    move-object/from16 v7, v39

    move-object/from16 v29, v2

    goto :goto_3ca

    :cond_42d
    return-object v15
.end method
