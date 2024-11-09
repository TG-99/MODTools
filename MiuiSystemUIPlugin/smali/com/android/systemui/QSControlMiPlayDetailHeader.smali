.class public final Lcom/android/systemui/QSControlMiPlayDetailHeader;
.super Landroid/widget/LinearLayout;
.source ""

# interfaces
.implements Landroidx/lifecycle/LifecycleOwner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;,
        Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;,
        Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;
    }
.end annotation


# static fields
.field public static final APPLICATION_MALL_PACKAGE_NAME:Ljava/lang/String; = "com.xiaomi.market"

.field public static final APPLICATION_MALL_XIAOMI_MUSIC_URI:Ljava/lang/String; = "market://details?id=com.miui.player"

.field public static final Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

.field public static final PREV_NEXT_TOUCH_INTERVAL:I = 0x7d0

.field public static final SEEK_BAR_TOUCH_INTERVAL:I = 0x3e8

.field public static SPEED_ARRAYS:Ljava/util/List; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public static final TAG:Ljava/lang/String; = "QSControlMiPlayDetailHeader"

.field public static final XIAOMI_MUSIC_PACKAGE_NAME:Ljava/lang/String; = "com.miui.player"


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

.field public appIcon:Landroid/widget/ImageView;

.field public cover:Landroid/widget/ImageView;

.field public final folmeAnim$delegate:Lf/c;

.field public hasCover:Z

.field public headerSizeCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;

.field public isVolumeBarInit:Z

.field public final mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

.field public mRef:Ljava/lang/String;

.field public mediaElapsedTime:Lcom/android/systemui/MediaTimeTextView;

.field public mediaTotalTime:Lcom/android/systemui/MediaTimeTextView;

.field public next:Landroid/widget/ImageView;

.field public play:Landroid/widget/ImageView;

.field public prev:Landroid/widget/ImageView;

.field public prevNextTouchTime:J

.field public seekBar:Landroid/widget/SeekBar;

.field public seekBarTouchTime:J

.field public subtitle:Landroid/widget/TextView;

.field public title:Landroid/widget/TextView;

.field public titleNoPlayback:Landroid/widget/TextView;

.field public trackingStarted:Z

.field public tvController:Landroid/view/View;

.field public tvControllerVisibilityCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;

.field public tvManager:Lcom/android/systemui/TvManger;

.field public videoFastForward:Landroid/view/View;

.field public videoPlay:Landroid/widget/ImageView;

.field public videoPlaySpeedIndex:I

.field public videoRewind:Landroid/view/View;

.field public volumeBar:Lcom/android/systemui/MiPlayVolumeBar;

.field public volumeBarContainer:Landroid/view/View;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Float;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lf/o/k;->d([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/QSControlMiPlayDetailHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILf/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/QSControlMiPlayDetailHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILf/t/d/g;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->_$_findViewCache:Ljava/util/Map;

    new-instance p1, Lcom/android/systemui/QSControlMiPlayDetailHeader$folmeAnim$2;

    invoke-direct {p1, p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$folmeAnim$2;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-static {p1}, Lf/d;->a(Lf/t/c/a;)Lf/c;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->folmeAnim$delegate:Lf/c;

    new-instance p1, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {p1, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILf/t/d/g;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/QSControlMiPlayDetailHeader;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$getAppIcon$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->appIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method public static final synthetic access$getApplicationIconSafely(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->getApplicationIconSafely(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getCover$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    return-object p0
.end method

.method public static final synthetic access$getMRef$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getMediaElapsedTime$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Lcom/android/systemui/MediaTimeTextView;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaElapsedTime:Lcom/android/systemui/MediaTimeTextView;

    return-object p0
.end method

.method public static final synthetic access$getMediaTotalTime$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Lcom/android/systemui/MediaTimeTextView;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaTotalTime:Lcom/android/systemui/MediaTimeTextView;

    return-object p0
.end method

.method public static final synthetic access$getPrevNextTouchTime$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)J
    .locals 2

    iget-wide v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prevNextTouchTime:J

    return-wide v0
.end method

.method public static final synthetic access$getTrackingStarted$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->trackingStarted:Z

    return p0
.end method

.method public static final synthetic access$getVolumeBar$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;)Lcom/android/systemui/MiPlayVolumeBar;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBar:Lcom/android/systemui/MiPlayVolumeBar;

    return-object p0
.end method

.method public static final synthetic access$setSeekBarTouchTime$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;J)V
    .locals 0

    iput-wide p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBarTouchTime:J

    return-void
.end method

.method public static final synthetic access$setTrackingStarted$p(Lcom/android/systemui/QSControlMiPlayDetailHeader;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->trackingStarted:Z

    return-void
.end method

.method public static final synthetic access$updateCover(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lcom/miui/miplay/audio/data/MediaMetaData;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateCover(Lcom/miui/miplay/audio/data/MediaMetaData;)V

    return-void
.end method

.method public static final synthetic access$updatePlayButton(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updatePlayButton()V

    return-void
.end method

.method private final addObservers()V
    .locals 3

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaySpeedList()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/r0;

    invoke-direct {v1, p0}, Lc/a/b/r0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMMediaMetaData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/e1;

    invoke-direct {v1, p0}, Lc/a/b/e1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMMediaDataManagerArt()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/h1;

    invoke-direct {v1, p0}, Lc/a/b/h1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMAppMetadata()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/p0;

    invoke-direct {v1, p0}, Lc/a/b/p0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    new-instance v0, Lf/t/d/v;

    invoke-direct {v0}, Lf/t/d/v;-><init>()V

    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaybackState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v1

    new-instance v2, Lc/a/b/n;

    invoke-direct {v2, p0, v0}, Lc/a/b/n;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lf/t/d/v;)V

    invoke-virtual {v1, p0, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPosition()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/b;

    invoke-direct {v1, p0}, Lc/a/b/b;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMOverAllVolumeProgress()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/s;

    invoke-direct {v1, p0}, Lc/a/b/s;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaySpeed()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/z;

    invoke-direct {v1, p0}, Lc/a/b/z;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMTvSelectStatus()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/f1;

    invoke-direct {v1, p0}, Lc/a/b/f1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getCastMode()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/MiPlayExtentionsKt;->toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/d0;

    invoke-direct {v1, p0}, Lc/a/b/d0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void
.end method

.method public static final addObservers$lambda-16(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/util/List;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sdk speedList:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",currentSpeed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaySpeed()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QSControlMiPlayDetailHeader"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    new-array p1, v2, [Ljava/lang/Float;

    aput-object v0, p1, v1

    invoke-static {p1}, Lf/o/k;->d([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    :cond_0
    sput-object p1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    sget-object p1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_1

    new-array p1, v2, [Ljava/lang/Float;

    aput-object v0, p1, v1

    invoke-static {p1}, Lf/o/k;->d([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    sput-object p1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    :cond_1
    sget-object p1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaySpeed()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    const-string v1, "MiPlayDetailViewModel.mPlaySpeed.value!!"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetVideoSpeedIndex(Ljava/util/List;F)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->setSpeedText()V

    return-void
.end method

.method public static final addObservers$lambda-17(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lcom/miui/miplay/audio/data/MediaMetaData;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "this$0"

    invoke-static {v0, v2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "tvController"

    const-string v3, "next"

    const-string v4, "prev"

    const-string v5, "titleNoPlayback"

    const-string v6, "seekBar"

    const-string v7, "subtitle"

    const/16 v8, 0x8

    const-string v9, "play"

    const-string v10, "title"

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v1, :cond_d

    iget-object v14, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->title:Landroid/widget/TextView;

    if-eqz v14, :cond_c

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v14, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->titleNoPlayback:Landroid/widget/TextView;

    if-eqz v14, :cond_b

    invoke-virtual {v14, v8}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v5, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->title:Landroid/widget/TextView;

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    const-string v14, "context"

    invoke-static {v8, v14}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lcom/android/systemui/MiPlayExtentionsKt;->betterTitle(Lcom/miui/miplay/audio/data/MediaMetaData;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lf/t/d/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->title:Landroid/widget/TextView;

    if-eqz v5, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v14}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1, v8}, Lcom/android/systemui/MiPlayExtentionsKt;->betterTitle(Lcom/miui/miplay/audio/data/MediaMetaData;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    invoke-static {v10}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_1
    :goto_0
    iget-object v5, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->subtitle:Landroid/widget/TextView;

    if-eqz v5, :cond_9

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v5, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->subtitle:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    invoke-static/range {p1 .. p1}, Lcom/android/systemui/MiPlayExtentionsKt;->betterArtistAlbum(Lcom/miui/miplay/audio/data/MediaMetaData;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual/range {p1 .. p1}, Lcom/miui/miplay/audio/data/MediaMetaData;->getMediaType()I

    move-result v5

    invoke-direct {v0, v5}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateMediaTypeContainerVisibility(I)V

    iget-boolean v5, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->hasCover:Z

    if-eqz v5, :cond_2

    invoke-virtual/range {p1 .. p1}, Lcom/miui/miplay/audio/data/MediaMetaData;->getArt()Landroid/graphics/Bitmap;

    move-result-object v5

    if-nez v5, :cond_2

    invoke-direct/range {p0 .. p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->getMediaCover()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-nez v5, :cond_2

    sget-object v5, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {v5}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getUiScope()Lg/a/j0;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    new-instance v5, Lcom/android/systemui/QSControlMiPlayDetailHeader$addObservers$2$1;

    invoke-direct {v5, v0, v13}, Lcom/android/systemui/QSControlMiPlayDetailHeader$addObservers$2$1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lf/q/d;)V

    const/16 v18, 0x3

    const/16 v19, 0x0

    move-object/from16 v17, v5

    invoke-static/range {v14 .. v19}, Lg/a/g;->a(Lg/a/j0;Lf/q/g;Lg/a/l0;Lf/t/c/p;ILjava/lang/Object;)Lg/a/s1;

    goto :goto_1

    :cond_2
    invoke-direct/range {p0 .. p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateCover(Lcom/miui/miplay/audio/data/MediaMetaData;)V

    :goto_1
    iget-object v5, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prev:Landroid/widget/ImageView;

    if-eqz v5, :cond_7

    invoke-virtual {v5, v11}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v4, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v4, :cond_6

    invoke-virtual {v4, v11}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v4, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->next:Landroid/widget/ImageView;

    if-eqz v4, :cond_5

    invoke-virtual {v4, v11}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v3, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz v3, :cond_4

    sget-object v4, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v4}, Lcom/android/systemui/MiPlayDetailViewModel;->allowControlRemoteTV()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/SeekBar;->setEnabled(Z)V

    iget-object v0, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_3

    sget v2, Lcom/android/systemui/miplay/R$id;->video_next:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual/range {p1 .. p1}, Lcom/miui/miplay/audio/data/MediaMetaData;->isSequel()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    goto/16 :goto_2

    :cond_3
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_4
    invoke-static {v6}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_5
    invoke-static {v3}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_6
    invoke-static {v9}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_7
    invoke-static {v4}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_8
    invoke-static {v7}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_9
    invoke-static {v7}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_a
    invoke-static {v10}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_b
    invoke-static {v5}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_c
    invoke-static {v10}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_d
    invoke-static {v0, v12, v11, v13}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateMediaTypeContainerVisibility$default(Lcom/android/systemui/QSControlMiPlayDetailHeader;IILjava/lang/Object;)V

    invoke-direct {v0, v12}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->setTvControlVisibility(Z)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->title:Landroid/widget/TextView;

    if-eqz v1, :cond_1b

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->titleNoPlayback:Landroid/widget/TextView;

    if-eqz v1, :cond_1a

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->subtitle:Landroid/widget/TextView;

    if-eqz v1, :cond_19

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    if-eqz v1, :cond_18

    sget v5, Lcom/android/systemui/miplay/R$drawable;->miplay_cover_default:I

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prev:Landroid/widget/ImageView;

    if-eqz v1, :cond_17

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v1, :cond_16

    invoke-virtual {v1, v11}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v1, :cond_15

    sget v4, Lcom/android/systemui/miplay/R$drawable;->miplay_detail_play:I

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v1, :cond_14

    invoke-virtual/range {p0 .. p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/android/systemui/miplay/R$string;->miplay_accessibility_play:I

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->next:Landroid/widget/ImageView;

    if-eqz v1, :cond_13

    invoke-virtual {v1, v12}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_12

    invoke-virtual {v1, v12}, Landroid/widget/SeekBar;->setEnabled(Z)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_11

    invoke-virtual {v1, v12}, Landroid/widget/SeekBar;->setProgress(I)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaElapsedTime:Lcom/android/systemui/MediaTimeTextView;

    if-eqz v1, :cond_10

    const-wide/16 v3, 0x0

    invoke-virtual {v1, v3, v4}, Lcom/android/systemui/MediaTimeTextView;->setMediaTime(J)V

    iget-object v1, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaTotalTime:Lcom/android/systemui/MediaTimeTextView;

    if-eqz v1, :cond_f

    invoke-virtual {v1, v3, v4}, Lcom/android/systemui/MediaTimeTextView;->setMediaTime(J)V

    iget-object v0, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_e

    sget v1, Lcom/android/systemui/miplay/R$id;->video_next:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v12}, Landroid/widget/ImageView;->setEnabled(Z)V

    :goto_2
    return-void

    :cond_e
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_f
    const-string v0, "mediaTotalTime"

    invoke-static {v0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_10
    const-string v0, "mediaElapsedTime"

    invoke-static {v0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_11
    invoke-static {v6}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_12
    invoke-static {v6}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_13
    invoke-static {v3}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_14
    invoke-static {v9}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_15
    invoke-static {v9}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_16
    invoke-static {v9}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_17
    invoke-static {v4}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_18
    const-string v0, "cover"

    invoke-static {v0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_19
    invoke-static {v7}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_1a
    invoke-static {v5}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13

    :cond_1b
    invoke-static {v10}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v13
.end method

.method public static final addObservers$lambda-19(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/util/HashMap;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {p1}, Lcom/android/systemui/MiPlayDetailViewModel;->getMMediaMetaData()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/miui/miplay/audio/data/MediaMetaData;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateCover(Lcom/miui/miplay/audio/data/MediaMetaData;)V

    :goto_0
    return-void
.end method

.method public static final addObservers$lambda-24(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lcom/miui/miplay/audio/data/AppMetaData;)V
    .locals 8

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object v1, v0

    goto :goto_1

    :cond_0
    sget-object v1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/miui/miplay/audio/data/AppMetaData;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->access$isInstalledAndVisible(Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "appMetaData.packageName:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/miui/miplay/audio/data/AppMetaData;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " could not be found"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "QSControlMiPlayDetailHeader"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/miui/miplay/audio/data/AppMetaData;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appMetaData.packageName"

    invoke-static {v1, v2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->getApplicationIconSafely(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const-string v2, "appIcon"

    if-eqz v1, :cond_3

    iget-object v3, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->appIcon:Landroid/widget/ImageView;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_2
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->appIcon:Landroid/widget/ImageView;

    if-eqz v1, :cond_6

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    if-eqz v1, :cond_5

    new-instance v2, Lc/a/b/b0;

    invoke-direct {v2, p0, p1}, Lc/a/b/b0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lcom/miui/miplay/audio/data/AppMetaData;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v1, Lf/n;->a:Lf/n;

    :goto_1
    if-nez v1, :cond_4

    sget-object v1, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {v1}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getUiScope()Lg/a/j0;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/android/systemui/QSControlMiPlayDetailHeader$addObservers$4$2$1;

    invoke-direct {v5, p0, p1, v0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$addObservers$4$2$1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lcom/miui/miplay/audio/data/AppMetaData;Lf/q/d;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lg/a/g;->a(Lg/a/j0;Lf/q/g;Lg/a/l0;Lf/t/c/p;ILjava/lang/Object;)Lg/a/s1;

    :cond_4
    return-void

    :cond_5
    const-string p0, "cover"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0

    :cond_6
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0
.end method

.method public static final addObservers$lambda-24$lambda-22$lambda-21(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lcom/miui/miplay/audio/data/AppMetaData;Landroid/view/View;)V
    .locals 2

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "QSControlMiPlayDetailHeader"

    const-string v0, "cover click"

    invoke-static {p2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p2, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {p2}, Lcom/android/systemui/MiPlayDetailViewModel;->getCpDeepLink()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p2, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p2}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->hasDeepLinkPermission()Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "this.context"

    invoke-static {p0, p2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->access$startAPPWithDeepLink(Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p1}, Lcom/miui/miplay/audio/data/AppMetaData;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    sget-object p2, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, v0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->collapseAndJump(Landroid/content/Context;Landroid/content/Intent;)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "cover"

    const-string p2, "miplay_card"

    invoke-static {p1, p2, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static final addObservers$lambda-25(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lf/t/d/v;Ljava/lang/Integer;)V
    .locals 6

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$updateJob"

    invoke-static {p1, p2}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prevNextTouchTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long p2, v0, v2

    if-ltz p2, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updatePlayButton()V

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lf/t/d/v;->a:Ljava/lang/Object;

    if-nez p2, :cond_1

    sget-object p2, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {p2}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getUiScope()Lg/a/j0;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/android/systemui/QSControlMiPlayDetailHeader$addObservers$5$1;

    const/4 p2, 0x0

    invoke-direct {v3, p0, p1, p2}, Lcom/android/systemui/QSControlMiPlayDetailHeader$addObservers$5$1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;Lf/t/d/v;Lf/q/d;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lg/a/g;->a(Lg/a/j0;Lf/q/g;Lg/a/l0;Lf/t/c/p;ILjava/lang/Object;)Lg/a/s1;

    move-result-object p2

    iput-object p2, p1, Lf/t/d/v;->a:Ljava/lang/Object;

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetMediaControllerAbility()V

    return-void
.end method

.method public static final addObservers$lambda-27(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Long;)V
    .locals 9

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMMediaMetaData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miui/miplay/audio/data/MediaMetaData;

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    const-string v2, "seekBar"

    const/4 v3, 0x0

    if-eqz v1, :cond_7

    const/16 v4, 0x64

    invoke-virtual {v1, v4}, Landroid/widget/SeekBar;->setMax(I)V

    iget-boolean v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->trackingStarted:Z

    if-nez v1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBarTouchTime:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x3e8

    cmp-long v1, v5, v7

    if-ltz v1, :cond_6

    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getDuration()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v1, v5, v7

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    long-to-float v2, v6

    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getDuration()J

    move-result-wide v6

    long-to-float v6, v6

    div-float/2addr v2, v6

    int-to-float v4, v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-virtual {v1, v2, v5}, Landroid/widget/SeekBar;->setProgress(IZ)V

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_2
    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v5, v5}, Landroid/widget/SeekBar;->setProgress(IZ)V

    :goto_0
    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaElapsedTime:Lcom/android/systemui/MediaTimeTextView;

    if-eqz v1, :cond_4

    const-string v2, "position"

    invoke-static {p1, v2}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Lcom/android/systemui/MediaTimeTextView;->setMediaTime(J)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaTotalTime:Lcom/android/systemui/MediaTimeTextView;

    if-eqz p0, :cond_3

    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getDuration()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/MediaTimeTextView;->setMediaTime(J)V

    goto :goto_1

    :cond_3
    const-string p0, "mediaTotalTime"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_4
    const-string p0, "mediaElapsedTime"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_5
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_6
    :goto_1
    return-void

    :cond_7
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3
.end method

.method public static final addObservers$lambda-28(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Integer;)V
    .locals 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->isVolumeBarInit:Z

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->getFolmeAnim()Lmiuix/animation/IStateStyle;

    move-result-object p0

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/android/systemui/MiPlayExtentionsKt;->getVIEW_PROPERTY_PROGRESS()Lmiuix/animation/property/ViewProperty;

    move-result-object v2

    aput-object v2, v0, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v0, v3

    invoke-interface {p0, v0}, Lmiuix/animation/IStateStyle;->setTo([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->getFolmeAnim()Lmiuix/animation/IStateStyle;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {}, Lcom/android/systemui/MiPlayExtentionsKt;->getVIEW_PROPERTY_PROGRESS()Lmiuix/animation/property/ViewProperty;

    move-result-object v4

    aput-object v4, v2, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v2, v3

    invoke-interface {v0, v2}, Lmiuix/animation/IStateStyle;->setTo([Ljava/lang/Object;)Lmiuix/animation/IStateStyle;

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBar:Lcom/android/systemui/MiPlayVolumeBar;

    if-eqz v0, :cond_1

    const-string v1, "it"

    invoke-static {p1, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    iput-boolean v3, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->isVolumeBarInit:Z

    :goto_0
    return-void

    :cond_1
    const-string p0, "volumeBar"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static final addObservers$lambda-29(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Float;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sdk speedList:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",currentSpeed:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaySpeed()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QSControlMiPlayDetailHeader"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    const-string v1, "speed"

    invoke-static {p1, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetVideoSpeedIndex(Ljava/util/List;F)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->setSpeedText()V

    return-void
.end method

.method public static final addObservers$lambda-30(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Boolean;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tvSelected"

    invoke-static {p1, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->setTvControlVisibility(Z)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetMediaControllerAbility()V

    return-void
.end method

.method public static final addObservers$lambda-31(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Integer;)V
    .locals 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/android/systemui/MiplayConstant;->INSTANCE:Lcom/android/systemui/MiplayConstant;

    invoke-virtual {v0}, Lcom/android/systemui/MiplayConstant;->getCAST_MODE_SUCCESS()I

    move-result v0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v0, :cond_2

    :goto_0
    sget-object v0, Lcom/android/systemui/MiplayConstant;->INSTANCE:Lcom/android/systemui/MiplayConstant;

    invoke-virtual {v0}, Lcom/android/systemui/MiplayConstant;->getCAST_MODE_IDLE()I

    move-result v0

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_3

    :cond_2
    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initVideoSpeed()V

    :cond_3
    :goto_1
    return-void
.end method

.method private final getApplicationIconSafely(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    :cond_0
    sget-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->access$isInstalledAndVisible(Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "getDrawable err:"

    invoke-static {p1, p0}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "QSControlMiPlayDetailHeader"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v1
.end method

.method private final getFolmeAnim()Lmiuix/animation/IStateStyle;
    .locals 1

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->folmeAnim$delegate:Lf/c;

    invoke-interface {p0}, Lf/c;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-folmeAnim>(...)"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lmiuix/animation/IStateStyle;

    return-object p0
.end method

.method private final getMediaCover()Landroid/graphics/drawable/Drawable;
    .locals 0

    sget-object p0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {p0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMediaDataManagerArt()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private final init()V
    .locals 2

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initUI()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initListener()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initMediaTypeContainerVisibility()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->addObservers()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initSeekbar()V

    new-instance v0, Lcom/android/systemui/TvManger;

    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-direct {v0, v1}, Lcom/android/systemui/TvManger;-><init>(Lcom/android/systemui/TvManger$TvInfoCallback;)V

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvManager:Lcom/android/systemui/TvManger;

    return-void
.end method

.method private final initListener()V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initOnClickListener()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initTvPanelListener()V

    return-void
.end method

.method private final initMediaTypeContainerVisibility()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateMediaTypeContainerVisibility$default(Lcom/android/systemui/QSControlMiPlayDetailHeader;IILjava/lang/Object;)V

    return-void
.end method

.method private final initOnClickListener()V
    .locals 6

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    new-instance v2, Lc/a/b/z0;

    invoke-direct {v2, p0}, Lc/a/b/z0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prev:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    new-instance v2, Lc/a/b/v0;

    invoke-direct {v2, p0}, Lc/a/b/v0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->next:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    new-instance v2, Lc/a/b/r1;

    invoke-direct {v2, p0}, Lc/a/b/r1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoRewind:Landroid/view/View;

    const-string v2, "videoRewind"

    if-eqz v0, :cond_5

    new-instance v3, Lc/a/b/r;

    invoke-direct {v3, p0}, Lc/a/b/r;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    const-string v3, "videoPlay"

    if-eqz v0, :cond_4

    new-instance v4, Lc/a/b/x0;

    invoke-direct {v4, p0}, Lc/a/b/x0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoFastForward:Landroid/view/View;

    const-string v4, "videoFastForward"

    if-eqz v0, :cond_3

    new-instance v5, Lc/a/b/i1;

    invoke-direct {v5, p0}, Lc/a/b/i1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoRewind:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoFastForward:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    return-void

    :cond_0
    invoke-static {v4}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v3}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v4}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v3}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_6
    const-string p0, "next"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_7
    const-string p0, "prev"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_8
    const-string p0, "play"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1
.end method

.method public static final initOnClickListener$lambda-10(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "QSControlMiPlayDetailHeader"

    const-string v0, "videoFastForward click"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lc/f/d/a/j/p0;->a()V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "\u5feb\u8fdb"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final initOnClickListener$lambda-5(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->onClickPlay()V

    return-void
.end method

.method public static final initOnClickListener$lambda-6(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "QSControlMiPlayDetailHeader"

    const-string v0, "prev click"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prevNextTouchTime:J

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lc/f/d/a/j/p0;->j()V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "prev"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final initOnClickListener$lambda-7(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "QSControlMiPlayDetailHeader"

    const-string v0, "next click"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prevNextTouchTime:J

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lc/f/d/a/j/p0;->g()V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "next"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final initOnClickListener$lambda-8(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "QSControlMiPlayDetailHeader"

    const-string v0, "videoRewind click"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lc/f/d/a/j/p0;->k()V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "\u5feb\u9000"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final initOnClickListener$lambda-9(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->onClickPlay()V

    return-void
.end method

.method private final initProgressSeekbar()V
    .locals 1
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    new-instance v0, Lcom/android/systemui/QSControlMiPlayDetailHeader$initProgressSeekbar$seekBarChangeListener$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$initProgressSeekbar$seekBarChangeListener$1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void

    :cond_0
    const-string p0, "seekBar"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final initSeekbar()V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initProgressSeekbar()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initVolumeSeekbar()V

    return-void
.end method

.method private final initTvPanelListener()V
    .locals 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    const/4 v1, 0x0

    const-string v2, "tvController"

    if-eqz v0, :cond_5

    sget v3, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v3, "tvController.speed"

    invoke-static {v0, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_4

    sget v3, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Lc/a/b/u0;

    invoke-direct {v3, p0}, Lc/a/b/u0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_3

    sget v3, Lcom/android/systemui/miplay/R$id;->open_remote_tv_view:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const-string v3, "tvController.open_remote_tv_view"

    invoke-static {v0, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_2

    sget v3, Lcom/android/systemui/miplay/R$id;->open_remote_tv_view:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    new-instance v3, Lc/a/b/w0;

    invoke-direct {v3, p0}, Lc/a/b/w0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_1

    sget v3, Lcom/android/systemui/miplay/R$id;->video_next:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const-string v3, "tvController.video_next"

    invoke-static {v0, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_0

    sget v1, Lcom/android/systemui/miplay/R$id;->video_next:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    new-instance v1, Lc/a/b/m1;

    invoke-direct {v1, p0}, Lc/a/b/m1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->isPlayingAdvertisement()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/j0;

    invoke-direct {v1, p0}, Lc/a/b/j0;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getCpStateLiveData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    new-instance v1, Lc/a/b/p;

    invoke-direct {v1, p0}, Lc/a/b/p;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    return-void

    :cond_0
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v1
.end method

.method public static final initTvPanelListener$lambda-11(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 3

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const-string v0, "QSControlMiPlayDetailHeader"

    if-nez p1, :cond_0

    const-string p0, "speed valued failed"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    const v1, 0x7fffffff

    if-lt p1, v1, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    :cond_1
    iget p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    iput p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    iget p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v2, "click tv speed:"

    invoke-static {v2, p1}, Lf/t/d/l;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->setSpeedText()V

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x0

    invoke-static {p1, v0, v1, v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    iget v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p1, v0}, Lc/f/d/a/j/p0;->b(F)V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "times"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final initTvPanelListener$lambda-12(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 12

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvManager:Lcom/android/systemui/TvManger;

    const/4 v0, 0x0

    const-string v1, "tvManager"

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/android/systemui/TvManger;->getTvId()Ljava/lang/String;

    move-result-object v4

    iget-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvManager:Lcom/android/systemui/TvManger;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/android/systemui/TvManger;->getTvName()Ljava/lang/String;

    move-result-object v8

    iget-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvManager:Lcom/android/systemui/TvManger;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/android/systemui/TvManger;->getMac()Ljava/lang/String;

    move-result-object v9

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "open_remote_tv_view tv id:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ",name:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ",tvMac:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "QSControlMiPlayDetailHeader"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    sget-object v2, Lcom/android/systemui/MLCardManager;->INSTANCE:Lcom/android/systemui/MLCardManager;

    sget-object p1, Lcom/android/systemui/MiPlayController;->INSTANCE:Lcom/android/systemui/MiPlayController;

    invoke-virtual {p1}, Lcom/android/systemui/BaseMiPlayController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v4}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v8}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    const/16 v10, 0x1c

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lcom/android/systemui/MLCardManager;->openTvCard$default(Lcom/android/systemui/MLCardManager;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)V

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "control"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0

    :cond_3
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v0
.end method

.method public static final initTvPanelListener$lambda-13(Lcom/android/systemui/QSControlMiPlayDetailHeader;Landroid/view/View;)V
    .locals 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "QSControlMiPlayDetailHeader"

    const-string v0, "next click"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prevNextTouchTime:J

    sget-object p1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lc/f/d/a/j/p0;->g()V

    :goto_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    const-string p1, "next"

    const-string v0, "miplay_card"

    invoke-static {p1, v0, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static final initTvPanelListener$lambda-14(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Boolean;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetMediaControllerAbility()V

    return-void
.end method

.method public static final initTvPanelListener$lambda-15(Lcom/android/systemui/QSControlMiPlayDetailHeader;Ljava/lang/Integer;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetMediaControllerAbility()V

    return-void
.end method

.method private final initUI()V
    .locals 4

    sget v0, Lcom/android/systemui/miplay/R$id;->cover:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.cover)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    const-string v1, "cover"

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    new-instance v3, Lcom/android/systemui/QSControlMiPlayDetailHeader$initUI$1;

    invoke-direct {v3, p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$initUI$1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    sget v0, Lcom/android/systemui/miplay/R$id;->app_icon:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.app_icon)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->appIcon:Landroid/widget/ImageView;

    sget v0, Lcom/android/systemui/miplay/R$id;->title:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.title)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->title:Landroid/widget/TextView;

    sget v0, Lcom/android/systemui/miplay/R$id;->title_no_play_back_history:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.title_no_play_back_history)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->titleNoPlayback:Landroid/widget/TextView;

    sget v0, Lcom/android/systemui/miplay/R$id;->subtitle:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.subtitle)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->subtitle:Landroid/widget/TextView;

    const-string v0, "prev_mv"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getIdIdentifier(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.prev)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prev:Landroid/widget/ImageView;

    const-string v0, "play_mv"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getIdIdentifier(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.play)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    const-string v0, "next_mv"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getIdIdentifier(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.next)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->next:Landroid/widget/ImageView;

    sget v0, Lcom/android/systemui/miplay/R$id;->tv_controller_panel:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.tv_controller_panel)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    sget v0, Lcom/android/systemui/miplay/R$id;->media_progress_bar:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.media_progress_bar)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    sget v0, Lcom/android/systemui/miplay/R$id;->media_elapsed_time:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.media_elapsed_time)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/android/systemui/MediaTimeTextView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaElapsedTime:Lcom/android/systemui/MediaTimeTextView;

    sget v0, Lcom/android/systemui/miplay/R$id;->media_total_time:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.media_total_time)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/android/systemui/MediaTimeTextView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mediaTotalTime:Lcom/android/systemui/MediaTimeTextView;

    sget v0, Lcom/android/systemui/miplay/R$id;->volume_row_slider:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.volume_row_slider)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/android/systemui/MiPlayVolumeBar;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBar:Lcom/android/systemui/MiPlayVolumeBar;

    sget v0, Lcom/android/systemui/miplay/R$id;->volume_bar_container:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.volume_bar_container)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBarContainer:Landroid/view/View;

    sget v0, Lcom/android/systemui/miplay/R$id;->video_rewind:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.video_rewind)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoRewind:Landroid/view/View;

    sget v0, Lcom/android/systemui/miplay/R$id;->video_play:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.video_play)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    sget v0, Lcom/android/systemui/miplay/R$id;->video_fastForward:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "requireViewById(R.id.video_fastForward)"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoFastForward:Landroid/view/View;

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prev:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->next:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->setTouchAnim(Landroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "next"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "play"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string p0, "prev"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2
.end method

.method private final initVideoSpeed()V
    .locals 3

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMMediaMetaData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miui/miplay/audio/data/MediaMetaData;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getMediaType()I

    move-result v0

    if-nez v0, :cond_1

    move v2, v1

    :cond_1
    :goto_0
    if-eqz v2, :cond_2

    const-string p0, "QSControlMiPlayDetailHeader"

    const-string v0, "initVideoSpeed failed,is audio meta"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetSpeedEnable()V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Lc/f/d/a/j/p0;->f()V

    :goto_1
    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->getMPlaySpeed()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lf/t/d/l;->a(Ljava/lang/Object;)V

    const-string v1, "MiPlayDetailViewModel.mPlaySpeed.value!!"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->initVideoSpeedArrays()V

    sget-object v1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetVideoSpeedIndex(Ljava/util/List;F)V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->setSpeedText()V

    return-void
.end method

.method private final initVideoSpeedArrays()V
    .locals 2

    sget-object p0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lc/f/d/a/j/p0;->c()V

    :goto_0
    new-array p0, v0, [Ljava/lang/Float;

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, p0, v0

    invoke-static {p0}, Lf/o/k;->d([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    return-void
.end method

.method private final initVolumeSeekbar()V
    .locals 4

    sget-object v0, Lcom/android/systemui/MiPlayDeviceVolumeBar;->INSTANCE:Lcom/android/systemui/MiPlayDeviceVolumeBar;

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBar:Lcom/android/systemui/MiPlayVolumeBar;

    const/4 v2, 0x0

    const-string v3, "volumeBar"

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lcom/android/systemui/MiPlayDeviceVolumeBar;->setTotalVolumeBar(Lcom/android/systemui/MiPlayVolumeBar;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBar:Lcom/android/systemui/MiPlayVolumeBar;

    if-eqz v0, :cond_0

    new-instance v1, Lcom/android/systemui/QSControlMiPlayDetailHeader$initVolumeSeekbar$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$initVolumeSeekbar$1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    invoke-virtual {v0, v1}, Lmiuix/androidbasewidget/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-void

    :cond_0
    invoke-static {v3}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-static {v3}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2
.end method

.method private final onClickPlay()V
    .locals 6

    const-string v0, "QSControlMiPlayDetailHeader"

    const-string v1, "play click"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prevNextTouchTime:J

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getTargetSession$default(Lcom/android/systemui/MiPlayDetailViewModel;Ljava/util/List;ILjava/lang/Object;)Lc/f/d/a/j/n0;

    move-result-object v0

    const-string v2, "pause"

    const-string v3, "context"

    const-string v4, "play"

    const-string v5, "miplay_card"

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lc/f/d/a/j/n0;->b()Lc/f/d/a/j/p0;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->allowControlRemoteTV()Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getCpDeepLink()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->nonNull(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v1, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {v1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->hasDeepLinkPermission()Z

    move-result v1

    if-eqz v1, :cond_2

    sget-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->jumpLastPlayingApp(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    invoke-static {v4, v5, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->isLocalPlaying()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lc/f/d/a/j/p0;->h()V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    invoke-static {v2, v5, v1}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lc/f/d/a/j/p0;->i()V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    invoke-static {v4, v5, v1}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    move-object v1, v0

    :goto_1
    if-nez v1, :cond_5

    sget-object v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->Companion:Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$Companion;->jumpLastPlayingApp(Landroid/content/Context;)V

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->isLocalPlaying()Z

    move-result v0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-static {v2, v5, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    invoke-static {v4, v5, p0}, Lmiui/systemui/miplay/tracker/MiPlayEventTracker;->trackClick(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public static final onOrientationChanged$lambda-33$getTopMargin(ILandroid/widget/SeekBar;Lcom/android/systemui/QSControlMiPlayDetailHeader;)I
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_2

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    sget p1, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_header_seek_bar_margin_top:I

    :goto_0
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1

    :cond_2
    iget-object p0, p2, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_5

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_1

    :cond_4
    sget p1, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_header_seek_bar_margin_top_land_with_tv_control_panel_visible:I

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_1

    :cond_7
    sget p1, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_header_seek_bar_margin_top_with_tv_control_panel_hide:I

    goto :goto_0

    :goto_1
    return v0

    :cond_8
    const-string p0, "tvController"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static final onOrientationChanged$lambda-36$getTopMargin-35(ILandroid/view/View;Lcom/android/systemui/QSControlMiPlayDetailHeader;)I
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    sget p1, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_header_volume_bar_margin_top:I

    :goto_0
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_1

    :cond_2
    iget-object p0, p2, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_5

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_1

    :cond_4
    sget p1, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_header_volume_bar_margin_top_with_tv_panel_visible:I

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_6

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_1

    :cond_7
    sget p1, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_header_volume_bar_margin_top_with_tv_panel_hide:I

    goto :goto_0

    :goto_1
    return v0

    :cond_8
    const-string p0, "tvController"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final resetMediaControllerAbility()V
    .locals 6

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->allowControlRemoteTV()Z

    move-result v0

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->resetSpeedEnable()V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    const-string v2, "tvController"

    const/4 v3, 0x0

    if-eqz v1, :cond_7

    sget v4, Lcom/android/systemui/miplay/R$id;->open_remote_tv_view:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setEnabled(Z)V

    sget-object v1, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v1}, Lcom/android/systemui/MiPlayDetailViewModel;->getMMediaMetaData()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/miui/miplay/audio/data/MediaMetaData;

    const/4 v4, 0x0

    if-nez v1, :cond_0

    move v1, v4

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/miui/miplay/audio/data/MediaMetaData;->isSequel()Z

    move-result v1

    :goto_0
    iget-object v5, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v5, :cond_6

    sget v2, Lcom/android/systemui/miplay/R$id;->video_next:I

    invoke-virtual {v5, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const/4 v5, 0x1

    if-eqz v0, :cond_1

    if-eqz v1, :cond_1

    move v4, v5

    :cond_1
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoRewind:Landroid/view/View;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v1, :cond_4

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setEnabled(Z)V

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoFastForward:Landroid/view/View;

    if-eqz v1, :cond_3

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    if-eqz p0, :cond_2

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setEnabled(Z)V

    return-void

    :cond_2
    const-string p0, "seekBar"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_3
    const-string p0, "videoFastForward"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_4
    const-string p0, "videoPlay"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_5
    const-string p0, "videoRewind"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3
.end method

.method private final resetSpeedEnable()V
    .locals 5

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->allowControlRemoteTV()Z

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    const-string v2, "tvController"

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    sget v4, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvManager:Lcom/android/systemui/TvManger;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/android/systemui/TvManger;->supportVideoFlowCapacity()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const-string p0, "tvManager"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_4

    sget v1, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz p0, :cond_3

    sget v2, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->isEnabled()Z

    move-result p0

    if-eqz p0, :cond_2

    sget p0, Lcom/android/systemui/miplay/R$color;->miplay_detail_item_tv_control_panel_speed_text_color:I

    goto :goto_1

    :cond_2
    sget p0, Lcom/android/systemui/miplay/R$color;->miplay_detail_item_tv_control_panel_speed_text_color_disable:I

    :goto_1
    invoke-virtual {v1, p0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_3
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_4
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_5
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3
.end method

.method private final resetVideoSpeedIndex(Ljava/util/List;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;F)V"
        }
    .end annotation

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    iget p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    :cond_0
    return-void
.end method

.method public static final setShowing$lambda-32(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestFocus()Z

    return-void
.end method

.method private final setSpeedText()V
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_0

    sget v1, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/android/systemui/QSControlMiPlayDetailHeader;->SPEED_ARRAYS:Ljava/util/List;

    iget p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlaySpeedIndex:I

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    rem-int/2addr p0, v3

    invoke-interface {v2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p0, 0x58

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const-string p0, "tvController"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setTvControlVisibility(Z)V
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvControllerVisibilityCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;->onTvControllerVisibilityChanged(Z)V

    :goto_1
    return-void

    :cond_2
    const-string p0, "tvController"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final updateCover(Lcom/miui/miplay/audio/data/MediaMetaData;)V
    .locals 4

    invoke-virtual {p1}, Lcom/miui/miplay/audio/data/MediaMetaData;->getArt()Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x1

    const-string v1, "cover"

    const/4 v2, 0x0

    if-nez p1, :cond_0

    move-object p1, v2

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    if-eqz v3, :cond_5

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iput-boolean v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->hasCover:Z

    sget-object p1, Lf/n;->a:Lf/n;

    :goto_0
    if-nez p1, :cond_4

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->getMediaCover()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    sget v0, Lcom/android/systemui/miplay/R$drawable;->miplay_cover_default:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->hasCover:Z

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v3, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->cover:Landroid/widget/ImageView;

    if-eqz v3, :cond_3

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iput-boolean v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->hasCover:Z

    return-void

    :cond_3
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_4
    :goto_1
    return-void

    :cond_5
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2
.end method

.method private final updateMediaTypeContainerVisibility(I)V
    .locals 4

    sget-object v0, Lcom/android/systemui/MediaTypeUtils;->INSTANCE:Lcom/android/systemui/MediaTypeUtils;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/MediaTypeUtils;->isAudioType(Ljava/lang/Integer;)Z

    move-result p1

    sget v0, Lcom/android/systemui/miplay/R$id;->container_audio:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    sget v0, Lcom/android/systemui/miplay/R$id;->container_video:I

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->requireViewById(I)Landroid/view/View;

    move-result-object p0

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static synthetic updateMediaTypeContainerVisibility$default(Lcom/android/systemui/QSControlMiPlayDetailHeader;IILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-direct {p0, p1}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->updateMediaTypeContainerVisibility(I)V

    return-void
.end method

.method private final updatePlayButton()V
    .locals 5

    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->isLocalPlaying()Z

    move-result v0

    const-string v1, "videoPlay"

    const-string v2, "play"

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    sget v4, Lcom/android/systemui/miplay/R$drawable;->miplay_detail_pause:I

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v4, Lcom/android/systemui/miplay/R$string;->miplay_accessibility_pause:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    sget v2, Lcom/android/systemui/miplay/R$drawable;->miplay_detail_pause:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v1, Lcom/android/systemui/miplay/R$string;->miplay_accessibility_pause:I

    :goto_0
    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_0
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_1
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_2
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_3
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_4
    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/MiPlayDetailViewModel;->isLocalPausing()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v0, :cond_8

    sget v4, Lcom/android/systemui/miplay/R$drawable;->miplay_detail_play:I

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v4, Lcom/android/systemui/miplay/R$string;->miplay_accessibility_play:I

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_6

    sget v2, Lcom/android/systemui/miplay/R$drawable;->miplay_detail_play:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    sget v1, Lcom/android/systemui/miplay/R$string;->miplay_accessibility_play:I

    goto :goto_0

    :cond_5
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_8
    invoke-static {v2}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_9
    :goto_1
    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->_$_findViewCache:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->_$_findViewCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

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

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    const-string v0, "event"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0x18

    if-eq v0, v1, :cond_0

    const/16 v2, 0x19

    if-eq v0, v2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, v1, :cond_1

    move p0, p1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    sget-object v0, Lcom/android/systemui/MiPlayDetailViewModel;->INSTANCE:Lcom/android/systemui/MiPlayDetailViewModel;

    invoke-virtual {v0, p0}, Lcom/android/systemui/MiPlayDetailViewModel;->doAdjustVolume(Z)V

    return p1

    :cond_2
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final getHeaderSizeCallback()Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->headerSizeCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;

    return-object p0
.end method

.method public getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public final getTvControllerVisibilityCallback()Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvControllerVisibilityCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;

    return-object p0
.end method

.method public hasOverlappingRendering()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onAttachedToWindow()V
    .locals 2

    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestFocus()Z

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 4

    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    const-string v1, "tvController"

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    sget v3, Lcom/android/systemui/miplay/R$id;->speed:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string v3, "tvController.speed"

    invoke-static {v0, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_7

    sget v3, Lcom/android/systemui/miplay/R$id;->video_next:I

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const-string v3, "tvController.video_next"

    invoke-static {v0, v3}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v0, :cond_6

    sget v1, Lcom/android/systemui/miplay/R$id;->open_remote_tv_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const-string v1, "tvController.open_remote_tv_view"

    invoke-static {v0, v1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->prev:Landroid/widget/ImageView;

    if-eqz v0, :cond_5

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->play:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->next:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoRewind:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object v0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoPlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->videoFastForward:Landroid/view/View;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/android/systemui/folme/ViewAnimExtentionsKt;->clearTouchAnim(Landroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "videoFastForward"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "videoPlay"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string p0, "videoRewind"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_3
    const-string p0, "next"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_4
    const-string p0, "play"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_5
    const-string p0, "prev"

    invoke-static {p0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_6
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_7
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2

    :cond_8
    invoke-static {v1}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v2
.end method

.method public onFinishInflate()V
    .locals 0

    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    invoke-direct {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->init()V

    return-void
.end method

.method public final onOrientationChanged(I)V
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->seekBar:Landroid/widget/SeekBar;

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    sget-object v4, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-static {v1, v2, v0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->onOrientationChanged$lambda-33$getTopMargin(ILandroid/widget/SeekBar;Lcom/android/systemui/QSControlMiPlayDetailHeader;)I

    move-result v5

    const/4 v6, 0x1

    invoke-virtual {v4, v2, v5, v6}, Lmiui/systemui/util/CommonUtils;->setMarginTop(Landroid/view/View;IZ)V

    iget-object v2, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvController:Landroid/view/View;

    if-eqz v2, :cond_5

    sget-object v7, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    :goto_0
    move v9, v5

    goto :goto_1

    :cond_0
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    sget v6, Lcom/android/systemui/miplay/R$dimen;->qs_control_detail_miplay_header_tv_controller_panel_width:I

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    move v9, v4

    :goto_1
    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object v8, v2

    invoke-static/range {v7 .. v12}, Lmiui/systemui/util/CommonUtils;->setLayoutWidth$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    sget-object v7, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    if-nez v4, :cond_2

    :goto_2
    move v9, v5

    goto :goto_3

    :cond_2
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    sget v5, Lcom/android/systemui/miplay/R$dimen;->miplay_detail_item_tv_control_panel_top_margin:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    move v9, v4

    :goto_3
    const/4 v10, 0x0

    const/4 v11, 0x2

    const/4 v12, 0x0

    move-object v8, v2

    invoke-static/range {v7 .. v12}, Lmiui/systemui/util/CommonUtils;->setMarginTop$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    iget-object v14, v0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->volumeBarContainer:Landroid/view/View;

    if-eqz v14, :cond_4

    sget-object v13, Lmiui/systemui/util/CommonUtils;->INSTANCE:Lmiui/systemui/util/CommonUtils;

    invoke-static {v1, v14, v0}, Lcom/android/systemui/QSControlMiPlayDetailHeader;->onOrientationChanged$lambda-36$getTopMargin-35(ILandroid/view/View;Lcom/android/systemui/QSControlMiPlayDetailHeader;)I

    move-result v15

    const/16 v16, 0x0

    const/16 v17, 0x2

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lmiui/systemui/util/CommonUtils;->setMarginTop$default(Lmiui/systemui/util/CommonUtils;Landroid/view/View;IZILjava/lang/Object;)V

    return-void

    :cond_4
    const-string v0, "volumeBarContainer"

    invoke-static {v0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_5
    const-string v0, "tvController"

    invoke-static {v0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3

    :cond_6
    const-string v0, "seekBar"

    invoke-static {v0}, Lf/t/d/l;->g(Ljava/lang/String;)V

    throw v3
.end method

.method public onSizeChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->headerSizeCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;->onSizeChanged()V

    :goto_0
    return-void
.end method

.method public final setHeaderSizeCallback(Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->headerSizeCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$HeaderSizeCallback;

    return-void
.end method

.method public final setShowing(ZLjava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    new-instance p1, Lc/a/b/g1;

    invoke-direct {p1, p0}, Lc/a/b/g1;-><init>(Lcom/android/systemui/QSControlMiPlayDetailHeader;)V

    const-wide/16 v0, 0x12c

    invoke-virtual {p0, p1, v0, v1}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object p2, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mRef:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->mLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    :goto_0
    invoke-virtual {p0, p1}, Landroidx/lifecycle/LifecycleRegistry;->setCurrentState(Landroidx/lifecycle/Lifecycle$State;)V

    return-void
.end method

.method public final setTvControllerVisibilityCallback(Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/QSControlMiPlayDetailHeader;->tvControllerVisibilityCallback:Lcom/android/systemui/QSControlMiPlayDetailHeader$TVControllerVisibilityCallback;

    return-void
.end method
