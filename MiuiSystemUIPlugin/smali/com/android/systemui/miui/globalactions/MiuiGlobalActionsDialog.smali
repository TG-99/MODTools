.class public Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;
.super Ljava/lang/Object;
.source ""

# interfaces
.implements Lcom/android/systemui/miui/globalactions/SliderView$Callback;


# static fields
.field public static final ACTION_AIRPLANE_MODE:I = 0x4

.field public static final ACTION_BOOTLOADER:I = 0x2

.field public static final ACTION_REBOOT:I = 0x1

.field public static final ACTION_RECOVERY:I = 0x3

.field public static final ACTION_SHUTDOWN:I = 0x0

.field public static final ACTION_SILENT_MODE:I = 0x5

.field public static final ACTION_UNKNOWN:I = -0x1

.field public static final CLICK_MOVE_Y:F = 20.0f

.field public static final CLICK_TIME:I = 0xc8

.field public static final DISMISS_REASONS:[Ljava/lang/String;

.field public static final DISMISS_REASON_BACK_CLICKED:I = 0x3

.field public static final DISMISS_REASON_CLICK_EMERGENCY_CALL:I = 0x5

.field public static final DISMISS_REASON_CLICK_SYSTEM_UPDATE:I = 0x6

.field public static final DISMISS_REASON_CONFIGURATION_CHANGED:I = 0x4

.field public static final DISMISS_REASON_SCREEN_OFF:I = 0x2

.field public static final DISMISS_REASON_TOUCH_OUTSIDE:I = 0x1

.field public static final DISMISS_REASON_UNKNOWN:I = 0x0

.field public static final KEYGUARD_DISMISS_MESSAGE:Ljava/lang/String; = "dismiss by global actions"

.field public static final KEY_TALKBACK:Ljava/lang/String; = "com.google.android.marvin.talkback/com.google.android.marvin.talkback.TalkBackService"

.field public static final SYSTEM_DIALOG_REASON_GLOBAL_ACTIONS:Ljava/lang/String; = "globalactions"

.field public static final SYSTEM_DIALOG_REASON_KEY:Ljava/lang/String; = "reason"

.field public static final TAG:Ljava/lang/String; = "MiuiGlobalActionsDialog"

.field public static final TYPE_HINGE_STATE:I = 0x1fa268f


# instance fields
.field public final mAccessibilityMgr:Landroid/view/accessibility/AccessibilityManager;

.field public mAlarmTextView:Landroid/widget/TextView;

.field public mAngleSensor:Landroid/hardware/Sensor;

.field public mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field public final mContext:Landroid/content/Context;

.field public mCurrentMS:J

.field public mDialog:Landroid/app/Dialog;

.field public mDownY:F

.field public mEmergencyCallButton:Landroid/widget/Button;

.field public mFoldStatus:Ljava/lang/Boolean;

.field public mIsAirplaneMode:Z

.field public mIsDismissing:Z

.field public mIsExtendedPowerMenu:Z

.field public mIsSilentMode:Z

.field public mMoveY:F

.field public mRoot:Landroid/widget/FrameLayout;

.field public mScreenWidth:I

.field public mSensorEventListener:Landroid/hardware/SensorEventListener;

.field public mSensorManager:Landroid/hardware/SensorManager;

.field public mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

.field public final mSliderViews:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/systemui/miui/globalactions/SliderView;",
            ">;"
        }
    .end annotation
.end field

.field public final mSysUIContext:Landroid/content/Context;

.field public mSystemUpdateButton:Landroid/widget/Button;

.field public mTalkbackLayout:Landroid/widget/FrameLayout;

.field public mWindow:Landroid/view/Window;

.field public final mWindowManager:Landroid/view/WindowManager;

.field public final mWindowManagerFuncs:Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    const-string v0, "unknown"

    const-string v1, "touch_outside"

    const-string v2, "screen_off"

    const-string v3, "back_clicked"

    const-string v4, "config_changed"

    const-string v5, "emergency_call"

    const-string v6, "system_update"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->DISMISS_REASONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsDismissing:Z

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsAirplaneMode:Z

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsSilentMode:Z

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsExtendedPowerMenu:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDownY:F

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mMoveY:F

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mCurrentMS:J

    new-instance v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$1;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$2;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSysUIContext:Landroid/content/Context;

    iput-object p3, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindowManagerFuncs:Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    const-string p2, "window"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindowManager:Landroid/view/WindowManager;

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    const-string p2, "accessibility"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/accessibility/AccessibilityManager;

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAccessibilityMgr:Landroid/view/accessibility/AccessibilityManager;

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    const-class p2, Landroid/hardware/SensorManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorManager:Landroid/hardware/SensorManager;

    const p2, 0x1fa268f

    invoke-virtual {p1, p2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAngleSensor:Landroid/hardware/Sensor;

    new-instance p1, Landroid/util/SparseArray;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Landroid/util/SparseArray;-><init>(I)V

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    return-void
.end method

.method public static synthetic access$000(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismiss(I)V

    return-void
.end method

.method public static synthetic access$100(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mFoldStatus:Ljava/lang/Boolean;

    return-object p0
.end method

.method public static synthetic access$102(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;Ljava/lang/Boolean;)Ljava/lang/Boolean;
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mFoldStatus:Ljava/lang/Boolean;

    return-object p1
.end method

.method public static synthetic access$200(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;Landroid/content/Context;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->isEnableTalkBack(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$400(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->isMoveTouch(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$500()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic access$600(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->launchSystemUpdater()V

    return-void
.end method

.method public static synthetic access$700(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSysUIContext:Landroid/content/Context;

    return-object p0
.end method

.method private addAlarmTextView()V
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAlarmTextView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAlarmTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/systemui/miui/globalactions/Util;->getAlarmTime(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAlarmTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/systemui/miui/globalactions/R$dimen;->alarm_text_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/systemui/miui/globalactions/R$dimen;->alarm_text_margin_bottom:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, v0, v1, v3, v2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->setViewAttr(Landroid/widget/TextView;FII)V

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAlarmTextView:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method private addEmergencyCallButton()V
    .locals 3

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mEmergencyCallButton:Landroid/widget/Button;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mEmergencyCallButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/systemui/miui/globalactions/R$string;->emergency_call:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Lcom/android/systemui/miui/globalactions/Util;->showSystemUpdate()Z

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mEmergencyCallButton:Landroid/widget/Button;

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->setButtonAttr(Landroid/widget/Button;Z)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mEmergencyCallButton:Landroid/widget/Button;

    new-instance v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$8;

    invoke-direct {v1, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$8;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private addSliderView(ILandroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V
    .locals 5

    new-instance v0, Lcom/android/systemui/miui/globalactions/SliderView;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p0, p1, p3}, Lcom/android/systemui/miui/globalactions/SliderView;-><init>(Landroid/content/Context;Lcom/android/systemui/miui/globalactions/SliderView$Callback;ILandroid/widget/FrameLayout;)V

    if-nez p1, :cond_0

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

    :cond_0
    iget-object p3, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {p3, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p3, 0x0

    invoke-virtual {v0, p3}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    invoke-virtual {v0, p3}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/systemui/miui/globalactions/R$dimen;->slider_width:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    iget-object v3, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/android/systemui/miui/globalactions/R$dimen;->slider_height:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    float-to-int v3, v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    if-eqz p1, :cond_2

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/android/systemui/miui/globalactions/R$dimen;->slider_margin_end:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    iget v3, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    add-int/2addr v2, v3

    mul-int/2addr v2, p1

    if-ltz v2, :cond_1

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_1
    mul-int/lit8 v2, v2, -0x1

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    :cond_2
    :goto_0
    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    sget v3, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_slider:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$3;

    invoke-direct {v2, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$3;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    invoke-virtual {p2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p1, :cond_3

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestFocus()Z

    :cond_3
    return-void
.end method

.method private addSystemUpdateButton()V
    .locals 3

    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSystemUpdateButton:Landroid/widget/Button;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSystemUpdateButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/systemui/miui/globalactions/R$string;->system_update:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSystemUpdateButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->setButtonAttr(Landroid/widget/Button;Z)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSystemUpdateButton:Landroid/widget/Button;

    new-instance v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$7;

    invoke-direct {v1, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$7;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private computeLeftMargin()I
    .locals 3

    iget v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mScreenWidth:I

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/systemui/miui/globalactions/R$dimen;->slider_margin_end:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    sub-int/2addr v0, v1

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/android/systemui/miui/globalactions/R$dimen;->slider_width:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    float-to-int p0, p0

    div-int/lit8 p0, p0, 0x2

    sub-int/2addr v0, p0

    return v0
.end method

.method private createAlphaAnimator(FFILandroid/view/View;)Landroid/animation/ObjectAnimator;
    .locals 1

    const/4 p0, 0x2

    new-array p0, p0, [F

    const/4 v0, 0x0

    aput p1, p0, v0

    const/4 p1, 0x1

    aput p2, p0, p1

    const-string p1, "alpha"

    invoke-static {p4, p1, p0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p0

    int-to-long p1, p3

    invoke-virtual {p0, p1, p2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    sget-object p1, Lcom/android/systemui/miui/globalactions/SliderView;->QUART_EASE_OUT:Landroid/view/animation/Interpolator;

    invoke-virtual {p0, p1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object p0
.end method

.method private static createLayoutTransition()Landroid/animation/LayoutTransition;
    .locals 5

    new-instance v0, Landroid/animation/LayoutTransition;

    invoke-direct {v0}, Landroid/animation/LayoutTransition;-><init>()V

    const-wide/16 v1, 0x64

    invoke-virtual {v0, v1, v2}, Landroid/animation/LayoutTransition;->setDuration(J)V

    const/4 v1, 0x2

    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const/4 v3, 0x0

    const-string v4, "alpha"

    invoke-static {v3, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/animation/LayoutTransition;->setAnimator(ILandroid/animation/Animator;)V

    sget-object v2, Lmiui/systemui/Interpolators;->ALPHA_IN:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1, v2}, Landroid/animation/LayoutTransition;->setInterpolator(ILandroid/animation/TimeInterpolator;)V

    new-array v1, v1, [F

    fill-array-data v1, :array_1

    invoke-static {v3, v4, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/animation/LayoutTransition;->setAnimator(ILandroid/animation/Animator;)V

    sget-object v1, Lmiui/systemui/Interpolators;->ALPHA_OUT:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v2, v1}, Landroid/animation/LayoutTransition;->setInterpolator(ILandroid/animation/TimeInterpolator;)V

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private createWindowParams()Landroid/view/WindowManager$LayoutParams;
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindow:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindow:Landroid/view/Window;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindow:Landroid/view/Window;

    const v2, 0x1008004

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/16 v1, 0x7e4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const v1, 0x8002

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->extraFlags:I

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    or-int/lit8 v1, v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    sget-object v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/miui/globalactions/Util;->inLargeScreen(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->screenOrientation:I

    :cond_0
    return-object v0
.end method

.method private dismiss(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsDismissing:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsDismissing:Z

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne p1, v1, :cond_0

    invoke-direct {p0, v2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismissSliderViews(Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->textViewAlphaAnimator(Z)V

    invoke-direct {p0, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismissSliderViews(Z)V

    :cond_1
    :goto_0
    sget-object p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->DISMISS_REASONS:[Ljava/lang/String;

    aget-object p0, p0, p1

    invoke-static {p0}, Lk/a/a/s/c;->a(Ljava/lang/String;)V

    return-void
.end method

.method private dismissKeyguardThenExecute(Ljava/lang/Runnable;)V
    .locals 2

    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Landroid/view/IWindowManager;->isKeyguardLocked()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$10;

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$10;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;Ljava/lang/Runnable;)V

    const-string p0, "dismiss by global actions"

    invoke-interface {v0, v1, p0}, Landroid/view/IWindowManager;->dismissKeyguard(Lcom/android/internal/policy/IKeyguardDismissCallback;Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object p1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dismissKeyguard Exception:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private dismissSliderViews(Z)V
    .locals 5

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    invoke-virtual {v0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/miui/globalactions/SliderView;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {v3}, Lcom/android/systemui/miui/globalactions/SliderView;->dismiss()V

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Lcom/android/systemui/miui/globalactions/SliderView;->dismissWithoutAnimation()V

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private initDialog()V
    .locals 3

    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    sget v2, Lcom/android/systemui/miui/globalactions/R$style;->Theme_MiuiGlobalAcionsDialog:I

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindow:Landroid/view/Window;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindow:Landroid/view/Window;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->isLargeMuiltDisplay()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->updateScreenSize()V

    :cond_0
    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->initViews()V

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->createWindowParams()Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private initViews()V
    .locals 10

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    sget v3, Lcom/android/systemui/miui/globalactions/R$color;->dark_bg_color:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v4, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    sget v5, Lcom/android/systemui/miui/globalactions/R$color;->parent_bg_color:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/android/systemui/miui/globalactions/R$string;->accessibility_back:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setAccessibilityHeading(Z)V

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->provideDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v5, v4

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->provideDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    sub-int/2addr v6, v4

    if-eqz v2, :cond_1

    move v9, v6

    move v6, v5

    move v5, v9

    :cond_1
    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/systemui/miui/globalactions/Util;->inLargeScreen(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_2
    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    iget-object v7, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->createLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-direct {p0, v2, v1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->addSliderView(ILandroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    iget-boolean v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsExtendedPowerMenu:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    const/4 v2, -0x1

    invoke-direct {p0, v2, v1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->addSliderView(ILandroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-direct {p0, v2, v1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->addSliderView(ILandroid/widget/FrameLayout;Landroid/widget/FrameLayout;)V

    :cond_3
    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->addAlarmTextView()V

    invoke-static {}, Lcom/android/systemui/miui/globalactions/Util;->showEmergencyCall()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->TAG:Ljava/lang/String;

    const-string v1, "showEmergencyCall"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->addEmergencyCallButton()V

    :cond_4
    invoke-static {}, Lcom/android/systemui/miui/globalactions/Util;->showSystemUpdate()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->TAG:Ljava/lang/String;

    const-string v1, "showSystemUpdate"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->addSystemUpdateButton()V

    :cond_5
    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    const/16 v1, 0x1602

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setSystemUiVisibility(I)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$4;

    invoke-direct {v1, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$4;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setFocusableInTouchMode(Z)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestFocus()Z

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$5;

    invoke-direct {v1, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$5;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$6;

    invoke-direct {v1, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$6;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private isEnableTalkBack(Landroid/content/Context;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "enabled_accessibility_services"

    invoke-static {p0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "com.google.android.marvin.talkback/com.google.android.marvin.talkback.TalkBackService"

    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    const-string v1, ""

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private isLargeMuiltDisplay()Z
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/miui/globalactions/Util;->inLargeScreen(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-boolean p0, Lcom/android/systemui/miui/globalactions/Util;->IS_MUILT_DISPLAY:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isMoveTouch(Landroid/view/MotionEvent;)Z
    .locals 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mMoveY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDownY:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    add-float/2addr v0, v2

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mMoveY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDownY:F

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {p0, v0, p1, v1}, Lcom/android/systemui/miui/globalactions/SliderView;->handleActionMove(FFZ)V

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mCurrentMS:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xc8

    cmp-long p1, v2, v4

    if-gez p1, :cond_2

    iget p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mMoveY:F

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float p1, p1, v0

    if-gez p1, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

    invoke-virtual {p0}, Lcom/android/systemui/miui/globalactions/SliderView;->handleActionUp()V

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDownY:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mMoveY:F

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mCurrentMS:J

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/miui/globalactions/SliderView;->handleActionDown(FZ)V

    :goto_0
    return v1
.end method

.method private launchSystemUpdater()V
    .locals 1

    new-instance v0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$9;

    invoke-direct {v0, p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog$9;-><init>(Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;)V

    invoke-direct {p0, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismissKeyguardThenExecute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private provideDisplayMetrics()Landroid/util/DisplayMetrics;
    .locals 1

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    return-object v0
.end method

.method private registerAngleSensorListener()V
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAngleSensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    :cond_0
    return-void
.end method

.method private setButtonAttr(Landroid/widget/Button;Z)V
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/systemui/miui/globalactions/R$dimen;->emergency_call_text_padding_left:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/systemui/miui/globalactions/R$dimen;->emergency_call_text_padding_top:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/Button;->setPadding(IIII)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinimumHeight(I)V

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcom/android/systemui/miui/globalactions/R$dimen;->emergency_call_text_margin_bottom_when_kddi:I

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcom/android/systemui/miui/globalactions/R$dimen;->emergency_call_text_margin_bottom:I

    :goto_0
    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/android/systemui/miui/globalactions/R$dimen;->emergency_call_text_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v2, p2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->setViewAttr(Landroid/widget/TextView;FII)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->emergency_call_bg:I

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setBackgroundResource(I)V

    return-void
.end method

.method private setViewAttr(Landroid/widget/TextView;FII)V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/android/systemui/miui/globalactions/R$color;->text_view_color:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string p2, "mipro-medium"

    invoke-static {p2, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p1}, Landroid/widget/TextView;->requestFocus()Z

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 p3, 0x51

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->isLargeMuiltDisplay()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->computeLeftMargin()I

    move-result p3

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    :cond_0
    iput p4, p2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showSliderViews()V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/miui/globalactions/SliderView;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindow:Landroid/view/Window;

    invoke-virtual {v2, v3}, Lcom/android/systemui/miui/globalactions/SliderView;->show(Landroid/view/Window;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private unregisterAngleSensorListener()V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAngleSensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mFoldStatus:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v1, p0, v0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    :cond_0
    return-void
.end method

.method private updateMargin(Landroid/view/View;Z)V
    .locals 2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p2, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->computeLeftMargin()I

    move-result p2

    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcom/android/systemui/miui/globalactions/R$dimen;->slider_margin_end:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1, v0}, Landroid/widget/FrameLayout;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method private updateScreenSize()V
    .locals 1

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->provideDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mScreenWidth:I

    return-void
.end method


# virtual methods
.method public action(IZ)V
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x2

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-direct {p0, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismiss(I)V

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/systemui/miui/volume/VolumeUtil;->isSilentMode(Landroid/content/Context;)Z

    move-result p1

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/android/systemui/miui/volume/VolumeUtil;->setSilenceMode(Landroid/content/Context;Z)V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismiss(I)V

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/android/systemui/miui/globalactions/Util;->isAirplaneMode(Landroid/content/Context;)Z

    move-result p1

    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/android/systemui/miui/globalactions/Util;->setAirplaneMode(Landroid/content/Context;Z)V

    goto :goto_0

    :pswitch_2
    const-string p0, "recovery"

    invoke-static {p0}, Lcom/android/systemui/miui/globalactions/Util;->forceReboot(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_3
    const-string p0, "bootloader"

    invoke-static {p0}, Lcom/android/systemui/miui/globalactions/Util;->forceReboot(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_4
    if-eqz p2, :cond_0

    invoke-direct {p0, v1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismiss(I)V

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindowManagerFuncs:Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;->reboot(Z)V

    goto :goto_0

    :pswitch_5
    if-eqz p2, :cond_1

    invoke-direct {p0, v1}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->dismiss(I)V

    :cond_1
    iget-object p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindowManagerFuncs:Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;

    invoke-interface {p0}, Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;->shutdown()V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getAction(II)I
    .locals 0

    const/4 p0, -0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-ne p2, p0, :cond_0

    const/4 p0, 0x5

    goto :goto_0

    :cond_0
    const/4 p0, 0x4

    goto :goto_0

    :pswitch_1
    if-ne p2, p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_0

    :pswitch_2
    if-ne p2, p0, :cond_2

    const/4 p0, 0x3

    goto :goto_0

    :cond_2
    const/4 p0, 0x2

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getActionImage(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    iget-boolean p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsSilentMode:Z

    if-eqz p0, :cond_0

    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_silent_on:I

    goto :goto_0

    :cond_0
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_silent_off:I

    goto :goto_0

    :pswitch_1
    iget-boolean p0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsAirplaneMode:Z

    if-eqz p0, :cond_1

    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_airplane_on:I

    goto :goto_0

    :cond_1
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_airplane_off:I

    goto :goto_0

    :pswitch_2
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_recovery:I

    goto :goto_0

    :pswitch_3
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_bootloader:I

    goto :goto_0

    :pswitch_4
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_reboot:I

    goto :goto_0

    :pswitch_5
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_shutdown:I

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getActionLabel(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->silent:I

    goto :goto_0

    :pswitch_1
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->airplane:I

    goto :goto_0

    :pswitch_2
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->recovery:I

    goto :goto_0

    :pswitch_3
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->bootloader:I

    goto :goto_0

    :pswitch_4
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->restart:I

    goto :goto_0

    :pswitch_5
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->power_off:I

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getActionMask(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_mask_silent:I

    goto :goto_0

    :pswitch_1
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_mask_airplane:I

    goto :goto_0

    :pswitch_2
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_mask_recovery:I

    goto :goto_0

    :pswitch_3
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_mask_bootloader:I

    goto :goto_0

    :pswitch_4
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_mask_reboot:I

    goto :goto_0

    :pswitch_5
    sget p0, Lcom/android/systemui/miui/globalactions/R$drawable;->ic_mask_shutdown:I

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getSliderDescription(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    goto :goto_0

    :pswitch_0
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->slider_view_content_right_description:I

    goto :goto_0

    :pswitch_1
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->slider_view_content_description:I

    goto :goto_0

    :pswitch_2
    sget p0, Lcom/android/systemui/miui/globalactions/R$string;->slider_view_content_left_description:I

    :goto_0
    return p0

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public isActionShutdown(I)Z
    .locals 0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    const/4 p0, 0x0

    goto :goto_0

    :pswitch_1
    const/4 p0, 0x1

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public onConfigChanged(Landroid/content/res/Configuration;)V
    .locals 1

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->isLargeMuiltDisplay()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->updateScreenSize()V

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->updateMargin(Landroid/view/View;Z)V

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAlarmTextView:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->updateMargin(Landroid/view/View;Z)V

    iget-object p1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mEmergencyCallButton:Landroid/widget/Button;

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->updateMargin(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method

.method public showDialog()V
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/miui/globalactions/ShutDownPasswordUtils;->isShutDownPasswordEnabled(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/miui/globalactions/Util;->isExtendedPowerMenu(Landroid/content/Context;)Z

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsExtendedPowerMenu:Z

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/miui/globalactions/Util;->isAirplaneMode(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsAirplaneMode:Z

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/miui/volume/VolumeUtil;->isSilentMode(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsSilentMode:Z

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindowManagerFuncs:Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;

    invoke-interface {v0}, Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;->onGlobalActionsShown()V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "com.xiaomi.system.devicelock.locked"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iput-boolean v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsDismissing:Z

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->initDialog()V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->showSliderViews()V

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    sget-boolean v0, Lcom/android/systemui/miui/globalactions/Util;->IS_MUILT_DISPLAY:Z

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->registerAngleSensorListener()V

    :cond_3
    return-void
.end method

.method public sliderViewDismiss()V
    .locals 2

    iget-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsDismissing:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mIsDismissing:Z

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mDialog:Landroid/app/Dialog;

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mRoot:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderView:Lcom/android/systemui/miui/globalactions/SliderView;

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mWindowManagerFuncs:Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;

    invoke-interface {v0}, Lcom/android/systemui/plugins/GlobalActions$GlobalActionsManager;->onGlobalActionsHidden()V

    sget-boolean v0, Lcom/android/systemui/miui/globalactions/Util;->IS_MUILT_DISPLAY:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->unregisterAngleSensorListener()V

    :cond_0
    return-void
.end method

.method public sliderViewDown(Lcom/android/systemui/miui/globalactions/SliderView;)V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/miui/globalactions/SliderView;

    if-eq v2, p1, :cond_0

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public sliderViewUp(Lcom/android/systemui/miui/globalactions/SliderView;)V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mTalkbackLayout:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setEnabled(Z)V

    iget-object v0, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSliderViews:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/miui/globalactions/SliderView;

    if-eq v2, p1, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public textViewAlphaAnimator(Z)V
    .locals 8

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/16 p1, 0xc8

    goto :goto_0

    :cond_0
    const/16 p1, 0x12c

    move v7, v1

    move v1, v0

    move v0, v7

    :goto_0
    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mAlarmTextView:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->createAlphaAnimator(FFILandroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    new-instance v3, Landroid/animation/AnimatorSet;

    invoke-direct {v3}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v4, 0x1

    new-array v5, v4, [Landroid/animation/Animator;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-virtual {v3, v5}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    invoke-static {}, Lcom/android/systemui/miui/globalactions/Util;->showEmergencyCall()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mEmergencyCallButton:Landroid/widget/Button;

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->createAlphaAnimator(FFILandroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    new-array v5, v4, [Landroid/animation/Animator;

    aput-object v2, v5, v6

    invoke-virtual {v3, v5}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :cond_1
    invoke-static {}, Lcom/android/systemui/miui/globalactions/Util;->showSystemUpdate()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->mSystemUpdateButton:Landroid/widget/Button;

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/systemui/miui/globalactions/MiuiGlobalActionsDialog;->createAlphaAnimator(FFILandroid/view/View;)Landroid/animation/ObjectAnimator;

    move-result-object p0

    new-array p1, v4, [Landroid/animation/Animator;

    aput-object p0, p1, v6

    invoke-virtual {v3, p1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :cond_2
    invoke-virtual {v3}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method
