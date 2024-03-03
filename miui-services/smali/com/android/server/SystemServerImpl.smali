.class public Lcom/android/server/SystemServerImpl;
.super Lcom/android/server/SystemServerStub;
.source "SystemServerImpl.java"


# annotations
.annotation runtime Lcom/miui/base/annotations/MiuiStubHead;
    manifestName = "com.android.server.MiuiStubImplManifest$$"
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field private static final TAG:Ljava/lang/String; = "SystemServerI"


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-string v0, "SystemServerI"

    const-class v1, Lcom/android/server/SystemServerImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    check-cast v1, Ldalvik/system/PathClassLoader;

    const-string v2, "/system/framework/miuix.jar"

    invoke-virtual {v1, v2}, Ldalvik/system/PathClassLoader;->addDexPath(Ljava/lang/String;)V

    :try_start_f
    const-string v2, "Load libmiui_service"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "miui_service"

    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_19
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_f .. :try_end_19} :catch_1a

    goto :goto_20

    :catch_1a
    move-exception v2

    const-string v3, "can\'t loadLibrary libmiui_service"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_20
    return-void
.end method

.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Lcom/android/server/SystemServerStub;-><init>()V

    :try_start_3
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    const-string v2, "cm8uYnVpbGQuaG9zdA"

    invoke-virtual {v0, v2}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    new-instance v2, Ljava/lang/String;

    const-string v3, "cm8ueGlhb21pLmRldmVsb3Blcmlk"

    invoke-virtual {v0, v3}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/String;-><init>([B)V

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/os/SystemProperties;->digestOf([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, 0x4ac7d60e    # 6548231.0f

    if-ne v1, v2, :cond_50

    new-instance v1, Ljava/lang/String;

    const-string v2, "cm8ucHJvZHVjdC5tb2RfZGV2aWNl"

    invoke-virtual {v0, v2}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/String;

    const-string v3, "eGlhb21pZXU"

    invoke-virtual {v0, v3}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_50
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_4e} :catch_4f

    goto :goto_6d

    :catch_4f
    move-exception v0

    :cond_50
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    const-string v2, "c3lzLnBvd2VyY3Rs"

    invoke-virtual {v0, v2}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    new-instance v2, Ljava/lang/String;

    const-string v3, "cmVib290"

    invoke-virtual {v0, v3}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    :goto_6d
    return-void
.end method


# virtual methods
.method addCameraCoveredManagerService(Landroid/content/Context;)V
    .registers 6

    const-string v0, "SystemServerI"

    :try_start_2
    const-string v1, "add CameraCoveredManagerService"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "camera_covered_service"

    new-instance v2, Lcom/android/server/cameracovered/MiuiCameraCoveredManagerService;

    invoke-direct {v2, p1}, Lcom/android/server/cameracovered/MiuiCameraCoveredManagerService;-><init>(Landroid/content/Context;)V

    invoke-static {v1, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_12

    goto :goto_29

    :catchall_12
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "add CameraCoveredManagerService fail "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    return-void
.end method

.method final addExtraServices(Landroid/content/Context;Z)V
    .registers 7

    const-string v0, "SystemServerI"

    sget-boolean v1, Lmiui/hardware/shoulderkey/ShoulderKeyManager;->SUPPORT_SHOULDERKEY:Z

    if-nez v1, :cond_a

    sget-boolean v1, Lmiui/hardware/shoulderkey/ShoulderKeyManager;->SUPPORT_MIGAMEMACRO:Z

    if-eqz v1, :cond_14

    :cond_a
    new-instance v1, Lcom/android/server/input/shoulderkey/ShoulderKeyManagerService;

    invoke-direct {v1, p1}, Lcom/android/server/input/shoulderkey/ShoulderKeyManagerService;-><init>(Landroid/content/Context;)V

    const-string v2, "shoulderkey"

    invoke-static {v2, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    :cond_14
    new-instance v1, Lcom/miui/server/SecurityManagerService;

    invoke-direct {v1, p1, p2}, Lcom/miui/server/SecurityManagerService;-><init>(Landroid/content/Context;Z)V

    const-string v2, "security"

    invoke-static {v2, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    new-instance v1, Lcom/miui/server/MiuiWebViewManagerService;

    invoke-direct {v1, p1}, Lcom/miui/server/MiuiWebViewManagerService;-><init>(Landroid/content/Context;)V

    const-string v2, "miuiwebview"

    invoke-static {v2, v1}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    const-class v1, Lcom/android/server/SystemServiceManager;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/SystemServiceManager;

    const-class v2, Lcom/miui/server/MiuiInitServer$Lifecycle;

    invoke-virtual {v1, v2}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    const-class v1, Lcom/android/server/SystemServiceManager;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/SystemServiceManager;

    if-eqz v1, :cond_44

    const-class v2, Lcom/miui/server/BackupManagerService$Lifecycle;

    invoke-virtual {v1, v2}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    :cond_44
    const-class v2, Lcom/android/server/SystemServiceManager;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/SystemServiceManager;

    const-class v3, Lcom/miui/server/stepcounter/StepCounterManagerService;

    invoke-virtual {v2, v3}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    new-instance v2, Lcom/miui/server/PerfShielderService;

    invoke-direct {v2, p1}, Lcom/miui/server/PerfShielderService;-><init>(Landroid/content/Context;)V

    const-string v3, "perfshielder"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    invoke-static {p1}, Lcom/miui/server/greeze/GreezeManagerService;->startService(Landroid/content/Context;)V

    invoke-static {}, Lcom/miui/server/car/MiuiCarServiceStub;->get()Lcom/miui/server/car/MiuiCarServiceStub;

    move-result-object v2

    invoke-virtual {v2}, Lcom/miui/server/car/MiuiCarServiceStub;->publishCarService()V

    :try_start_65
    const-string v2, "turbosched"

    new-instance v3, Lcom/miui/server/turbosched/TurboSchedManagerService;

    invoke-direct {v3, p1}, Lcom/miui/server/turbosched/TurboSchedManagerService;-><init>(Landroid/content/Context;)V

    invoke-static {v2, v3}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_6f} :catch_70

    goto :goto_76

    :catch_70
    move-exception v2

    const-string v3, "Failed to start TurboSchedManagerService"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_76
    new-instance v2, Lcom/android/server/am/ProcessManagerService;

    invoke-direct {v2, p1}, Lcom/android/server/am/ProcessManagerService;-><init>(Landroid/content/Context;)V

    const-string v3, "ProcessManager"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    new-instance v2, Lcom/miui/server/rtboost/SchedBoostService;

    invoke-direct {v2, p1}, Lcom/miui/server/rtboost/SchedBoostService;-><init>(Landroid/content/Context;)V

    const-string v3, "SchedBoostService"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    new-instance v2, Lcom/miui/server/MiuiCldService;

    invoke-direct {v2, p1}, Lcom/miui/server/MiuiCldService;-><init>(Landroid/content/Context;)V

    const-string v3, "miui.cld.service"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    invoke-static {}, Lcom/miui/server/MiuiFboService;->getInstance()Lcom/miui/server/MiuiFboService;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/miui/server/MiuiFboService;->forSystemServerInitialization(Landroid/content/Context;)Lcom/miui/server/MiuiFboService;

    move-result-object v2

    const-string v3, "miui.fbo.service"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    new-instance v2, Lcom/miui/server/MiuiSwapService;

    invoke-direct {v2, p1}, Lcom/miui/server/MiuiSwapService;-><init>(Landroid/content/Context;)V

    const-string v3, "miui.swap.service"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    new-instance v2, Lcom/android/server/am/MiuiMemoryService;

    invoke-direct {v2, p1}, Lcom/android/server/am/MiuiMemoryService;-><init>(Landroid/content/Context;)V

    const-string v3, "miui.memory.service"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    invoke-static {}, Lcom/miui/server/MiuiDfcService;->getInstance()Lcom/miui/server/MiuiDfcService;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/miui/server/MiuiDfcService;->forDfcInitialization(Landroid/content/Context;)Lcom/miui/server/MiuiDfcService;

    move-result-object v2

    const-string v3, "miui.dfc.service"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    const-string v2, "persist.sys.debug.enable_sentinel_memory_monitor"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_dd

    const-string v2, "ro.debuggable"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_dd

    new-instance v2, Lcom/miui/server/sentinel/MiuiSentinelService;

    invoke-direct {v2, p1}, Lcom/miui/server/sentinel/MiuiSentinelService;-><init>(Landroid/content/Context;)V

    const-string v3, "miui.sentinel.service"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    :cond_dd
    new-instance v2, Lcom/miui/whetstone/server/WhetstoneActivityManagerService;

    invoke-direct {v2, p1}, Lcom/miui/whetstone/server/WhetstoneActivityManagerService;-><init>(Landroid/content/Context;)V

    const-string v3, "whetstone.activity"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    invoke-static {}, Landroid/util/MiuiAppSizeCompatModeImpl;->getInstance()Landroid/util/MiuiAppSizeCompatModeImpl;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/MiuiAppSizeCompatModeImpl;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_fb

    new-instance v2, Lcom/android/server/wm/MiuiSizeCompatService;

    invoke-direct {v2, p1}, Lcom/android/server/wm/MiuiSizeCompatService;-><init>(Landroid/content/Context;)V

    const-string v3, "MiuiSizeCompat"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    :cond_fb
    :try_start_fb
    const-string v2, "MiuiInputManager"

    new-instance v3, Lcom/android/server/input/MiuiInputManagerService;

    invoke-direct {v3, p1}, Lcom/android/server/input/MiuiInputManagerService;-><init>(Landroid/content/Context;)V

    invoke-static {v2, v3}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_105} :catch_106

    goto :goto_10c

    :catch_106
    move-exception v2

    const-string v3, "add MiuiInputManager error"

    invoke-static {v0, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_10c
    invoke-static {}, Lcom/android/server/display/ScreenEffectService;->startScreenEffectService()V

    invoke-static {}, Lcom/android/server/MiuiFgThread;->initialMiuiFgThread()V

    sget-boolean v2, Lcom/miui/enterprise/settings/EnterpriseSettings;->ENTERPRISE_ACTIVATED:Z

    if-eqz v2, :cond_119

    invoke-static {p1}, Lcom/miui/server/enterprise/EnterpriseManagerService;->init(Landroid/content/Context;)V

    :cond_119
    invoke-static {p1}, Lcom/android/server/am/SmartPowerService;->startService(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/miui/server/migard/MiGardService;->startService(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/miui/server/migameshow/MiGameShowService;->startService(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/xiaomi/mirror/service/MirrorService;->init(Landroid/content/Context;)V

    invoke-static {}, Lcom/android/server/MiuiCommonCloudServiceStub;->getInstance()Lcom/android/server/MiuiCommonCloudServiceStub;

    move-result-object v2

    invoke-interface {v2, p1}, Lcom/android/server/MiuiCommonCloudServiceStub;->init(Landroid/content/Context;)V

    const-string v2, "ro.miui.build.region"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "cn"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_149

    const-class v2, Lcom/android/server/SystemServiceManager;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/SystemServiceManager;

    const-class v3, Lcom/miui/server/rescue/BrokenScreenRescueService;

    invoke-virtual {v2, v3}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    :cond_149
    invoke-static {}, Landroid/appcompat/ApplicationCompatUtilsStub;->get()Landroid/appcompat/ApplicationCompatUtilsStub;

    move-result-object v2

    invoke-interface {v2}, Landroid/appcompat/ApplicationCompatUtilsStub;->isAppCompatEnabled()Z

    move-result v2

    if-eqz v2, :cond_163

    invoke-static {}, Lcom/android/server/wm/ApplicationCompatRouterStub;->get()Lcom/android/server/wm/ApplicationCompatRouterStub;

    invoke-static {}, Landroid/appcompat/ApplicationCompatUtilsStub;->get()Landroid/appcompat/ApplicationCompatUtilsStub;

    move-result-object v2

    invoke-interface {v2}, Landroid/appcompat/ApplicationCompatUtilsStub;->isContinuityEnabled()Z

    move-result v2

    if-eqz v2, :cond_163

    invoke-static {}, Lcom/android/server/wm/AppContinuityRouterStub;->get()Lcom/android/server/wm/AppContinuityRouterStub;

    :cond_163
    invoke-static {}, Lcom/miui/server/MiuiFreeDragService;->getInstance()Lcom/miui/server/MiuiFreeDragService;

    move-result-object v2

    const-string v3, "MiuiFreeDragService"

    invoke-static {v3, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V

    :try_start_16c
    invoke-static {p1}, Lcom/android/server/storage/PackageCompressService;->schedule(Landroid/content/Context;)V
    :try_end_16f
    .catchall {:try_start_16c .. :try_end_16f} :catchall_170

    goto :goto_176

    :catchall_170
    move-exception v2

    const-string v3, "starting PackageCompressService error"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_176
    invoke-static {p1}, Leu/xiaomi/server/InjectProviderService;->startService(Landroid/content/Context;)V

    return-void
.end method

.method addMagicPointerManagerService(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Lcom/android/server/wm/WindowManagerService;Lcom/android/server/input/InputManagerService;)V
    .registers 6

    sget-boolean v0, Lmiui/os/DeviceFeature;->IS_SUPPORT_MAGIC_POINTER:Z

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/android/server/wm/MiuiMagicPointerServiceStub;->get()Lcom/android/server/wm/MiuiMagicPointerServiceStub;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/android/server/wm/MiuiMagicPointerServiceStub;->publishMiuiMagicPointerService(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Lcom/android/server/wm/WindowManagerService;Lcom/android/server/input/InputManagerService;)V

    :cond_b
    return-void
.end method

.method addMiuiPeriodicCleanerService(Lcom/android/server/wm/ActivityTaskManagerService;)V
    .registers 4

    const-string v0, "persist.sys.periodic.enable"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    :cond_a
    const-string v0, "SystemServerI"

    const-string v1, "start PeriodicCleanerService"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-class v0, Lcom/android/server/SystemServiceManager;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/SystemServiceManager;

    if-eqz v0, :cond_2b

    const-class v1, Lcom/android/server/am/PeriodicCleanerService;

    invoke-virtual {v0, v1}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;

    const-class v1, Lcom/android/server/am/PeriodicCleanerInternalStub;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/PeriodicCleanerInternalStub;

    invoke-virtual {p1, v1}, Lcom/android/server/wm/ActivityTaskManagerService;->setPeriodicCleaner(Lcom/android/server/am/PeriodicCleanerInternalStub;)V

    :cond_2b
    return-void
.end method

.method addMiuiRestoreManagerService(Landroid/content/Context;Lcom/android/server/pm/Installer;)V
    .registers 7

    const-string v0, "SystemServerI"

    :try_start_2
    const-string v1, "add MiuiRestoreManagerService"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "miui.restore.service"

    new-instance v2, Lcom/android/server/MiuiRestoreManagerService;

    invoke-direct {v2, p1, p2}, Lcom/android/server/MiuiRestoreManagerService;-><init>(Landroid/content/Context;Lcom/android/server/pm/Installer;)V

    invoke-static {v1, v2}, Landroid/os/ServiceManager;->addService(Ljava/lang/String;Landroid/os/IBinder;)V
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_12

    goto :goto_29

    :catchall_12
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "add MiuiRestoreManagerService fail "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    return-void
.end method

.method createLightsServices()Ljava/lang/Class;
    .registers 2

    const-class v0, Lcom/android/server/lights/MiuiLightsService;

    return-object v0
.end method

.method createPhoneWindowManager()Lcom/android/server/policy/PhoneWindowManager;
    .registers 2

    new-instance v0, Lcom/android/server/policy/MiuiPhoneWindowManager;

    invoke-direct {v0}, Lcom/android/server/policy/MiuiPhoneWindowManager;-><init>()V

    return-object v0
.end method

.method public getConnectivitylibpath()Ljava/lang/String;
    .registers 2

    const-string v0, ":/system_ext/framework/miui-connectivity-service.jar"

    return-object v0
.end method

.method public getMiuilibpath()Ljava/lang/String;
    .registers 2

    const-string v0, ":/system_ext/framework/miui-wifi-service.jar"

    return-object v0
.end method

.method magicPointerManagerServiceSystemReady()V
    .registers 4

    invoke-static {}, Lcom/android/server/wm/MiuiMagicPointerServiceStub;->get()Lcom/android/server/wm/MiuiMagicPointerServiceStub;

    move-result-object v0

    if-eqz v0, :cond_27

    :try_start_6
    invoke-static {}, Lcom/android/server/wm/MiuiMagicPointerServiceStub;->get()Lcom/android/server/wm/MiuiMagicPointerServiceStub;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wm/MiuiMagicPointerServiceStub;->systemReady()V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_e

    goto :goto_27

    :catchall_e
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MiuiMagicPointerService.systemReady(); fail "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SystemServerI"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_27
    :goto_27
    return-void
.end method

.method markBootDexopt(JJ)V
    .registers 8

    invoke-static {}, Lmiui/mqsas/sdk/BootEventManager;->getInstance()Lmiui/mqsas/sdk/BootEventManager;

    move-result-object v0

    sub-long v1, p3, p1

    invoke-virtual {v0, v1, v2}, Lmiui/mqsas/sdk/BootEventManager;->setBootDexopt(J)V

    return-void
.end method

.method markPmsScan(JJ)V
    .registers 6

    invoke-static {}, Lmiui/mqsas/sdk/BootEventManager;->getInstance()Lmiui/mqsas/sdk/BootEventManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lmiui/mqsas/sdk/BootEventManager;->setPmsScanStart(J)V

    invoke-static {}, Lmiui/mqsas/sdk/BootEventManager;->getInstance()Lmiui/mqsas/sdk/BootEventManager;

    move-result-object v0

    invoke-virtual {v0, p3, p4}, Lmiui/mqsas/sdk/BootEventManager;->setPmsScanEnd(J)V

    return-void
.end method

.method markSystemRun(J)V
    .registers 8

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lmiui/mqsas/sdk/BootEventManager;->getInstance()Lmiui/mqsas/sdk/BootEventManager;

    move-result-object v2

    sub-long v3, v0, p1

    invoke-virtual {v2, v3, v4}, Lmiui/mqsas/sdk/BootEventManager;->setZygotePreload(J)V

    invoke-static {}, Lmiui/mqsas/sdk/BootEventManager;->getInstance()Lmiui/mqsas/sdk/BootEventManager;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lmiui/mqsas/sdk/BootEventManager;->setSystemRun(J)V

    invoke-static {}, Lcom/android/server/wm/MiuiEmbeddingWindowServiceStubHead;->isActivityEmbeddingEnable()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-static {}, Lcom/android/server/wm/MiuiEmbeddingWindowServiceStubHead;->get()Lcom/android/server/wm/MiuiEmbeddingWindowServiceStubHead;

    :cond_1d
    invoke-static {}, Lcom/android/server/autoui/MiuiAutoUIManagerServiceStubHead;->isAutoUIEnable()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-static {}, Lcom/android/server/autoui/MiuiAutoUIManagerServiceStubHead;->get()Lcom/android/server/autoui/MiuiAutoUIManagerServiceStubHead;

    :cond_26
    invoke-static {}, Lcom/android/server/wm/MiuiMagicPointerServiceStubHead;->isMiuiMagicPointerEnable()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-static {}, Lcom/android/server/wm/MiuiMagicPointerServiceStubHead;->get()Lcom/android/server/wm/MiuiMagicPointerServiceStubHead;

    invoke-static {}, Landroid/magicpointer/util/MiuiMagicPointerUtilsStubHead;->get()Landroid/magicpointer/util/MiuiMagicPointerUtilsStubHead;

    :cond_32
    return-void
.end method
