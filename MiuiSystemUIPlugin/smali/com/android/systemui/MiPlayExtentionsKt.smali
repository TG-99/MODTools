.class public final Lcom/android/systemui/MiPlayExtentionsKt;
.super Ljava/lang/Object;
.source ""


# static fields
.field public static final MIPLAY_DEVICE_TYPE_CAR:I = 0x5

.field public static final MIPLAY_DEVICE_TYPE_PAD:I = 0x12

.field public static final MIPLAY_DEVICE_TYPE_PC:I = 0x3

.field public static final MIPLAY_DEVICE_TYPE_PHONE:I = 0x1

.field public static final MIPLAY_DEVICE_TYPE_SPEAKER:I = 0x4

.field public static final MIPLAY_DEVICE_TYPE_SPEAKER_SCREEN:I = 0x10

.field public static final MIPLAY_DEVICE_TYPE_SURROUND:I = 0x13

.field public static final MIPLAY_DEVICE_TYPE_TV:I = 0x2

.field public static final MIPLAY_DEVICE_TYPE_WATCH:I = 0x11

.field public static final REF_MIUIMUSIC_NOWPLAYING:Ljava/lang/String; = "miuimusic_nowplaying"

.field public static final REF_NFC:Ljava/lang/String; = "nfc"

.field public static final VIEW_PROPERTY_PROGRESS:Lmiuix/animation/property/ViewProperty;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/android/systemui/MiPlayExtentionsKt$VIEW_PROPERTY_PROGRESS$1;

    invoke-direct {v0}, Lcom/android/systemui/MiPlayExtentionsKt$VIEW_PROPERTY_PROGRESS$1;-><init>()V

    sput-object v0, Lcom/android/systemui/MiPlayExtentionsKt;->VIEW_PROPERTY_PROGRESS:Lmiuix/animation/property/ViewProperty;

    return-void
.end method

.method public static final betterArtistAlbum(Lcom/miui/miplay/audio/data/MediaMetaData;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getArtist()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getAlbum()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getArtist()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getAlbum()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getArtist()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getArtist()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getAlbum()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getAlbum()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_2
    const-string p0, ""

    :goto_0
    return-object p0
.end method

.method public static final betterTitle(Lcom/miui/miplay/audio/data/MediaMetaData;Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/android/systemui/miplay/R$string;->miplay_song_title_empty:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getTitle()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final fetchConnectionState(Lc/f/d/a/j/o0;ILf/q/d;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/f/d/a/j/o0;",
            "I",
            "Lf/q/d<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object v0, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {v0}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getWorkerDispatcher()Lg/a/e0;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/MiPlayExtentionsKt$fetchConnectionState$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/android/systemui/MiPlayExtentionsKt$fetchConnectionState$2;-><init>(Lc/f/d/a/j/o0;ILf/q/d;)V

    invoke-static {v0, v1, p2}, Lg/a/g;->a(Lf/q/g;Lf/t/c/p;Lf/q/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final fetchMediaMetaData(Lc/f/d/a/j/o0;Lf/q/d;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/f/d/a/j/o0;",
            "Lf/q/d<",
            "-",
            "Lcom/miui/miplay/audio/data/MediaMetaData;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object v0, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {v0}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getWorkerDispatcher()Lg/a/e0;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/MiPlayExtentionsKt$fetchMediaMetaData$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/MiPlayExtentionsKt$fetchMediaMetaData$2;-><init>(Lc/f/d/a/j/o0;Lf/q/d;)V

    invoke-static {v0, v1, p1}, Lg/a/g;->a(Lf/q/g;Lf/t/c/p;Lf/q/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final fetchPlaybackState(Lc/f/d/a/j/o0;Lf/q/d;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/f/d/a/j/o0;",
            "Lf/q/d<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object v0, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {v0}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getWorkerDispatcher()Lg/a/e0;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/MiPlayExtentionsKt$fetchPlaybackState$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/MiPlayExtentionsKt$fetchPlaybackState$2;-><init>(Lc/f/d/a/j/o0;Lf/q/d;)V

    invoke-static {v0, v1, p1}, Lg/a/g;->a(Lf/q/g;Lf/t/c/p;Lf/q/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final fetchVolume(Lc/f/d/a/j/o0;Lf/q/d;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/f/d/a/j/o0;",
            "Lf/q/d<",
            "-",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    sget-object v0, Lmiui/systemui/util/concurrency/ConcurrencyModule;->INSTANCE:Lmiui/systemui/util/concurrency/ConcurrencyModule;

    invoke-virtual {v0}, Lmiui/systemui/util/concurrency/ConcurrencyModule;->getWorkerDispatcher()Lg/a/e0;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/MiPlayExtentionsKt$fetchVolume$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/MiPlayExtentionsKt$fetchVolume$2;-><init>(Lc/f/d/a/j/o0;Lf/q/d;)V

    invoke-static {v0, v1, p1}, Lg/a/g;->a(Lf/q/g;Lf/t/c/p;Lf/q/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final getBluetoothMac(Lcom/miui/miplay/audio/data/DeviceInfo;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    const-string v0, ""

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "bluetoothMac"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method public static final getDeviceSubTypeStatName(Lc/f/d/a/j/o0;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/DeviceInfo;->isGroupDevice()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "stereo"

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getType()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const-string p0, "unknown"

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isBluetoothTv(Lc/f/d/a/j/o0;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "tv"

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->isBluetoothHeadset()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "headset"

    goto :goto_0

    :cond_3
    const-string p0, "speaker"

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    const-string v0, "deviceInfo"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getMiPlayDeviceSubTypeStatName(Lcom/miui/miplay/audio/data/DeviceInfo;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_5
    sget-boolean p0, Lmiui/os/Build;->IS_TABLET:Z

    if-eqz p0, :cond_6

    const-string p0, "pad"

    goto :goto_0

    :cond_6
    const-string p0, "phone"

    :goto_0
    return-object p0
.end method

.method public static final getFullName(Lc/f/d/a/j/o0;Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isLocalSpeaker(Lc/f/d/a/j/o0;)Z

    move-result v0

    const/4 v0, 0x0

    if-eqz v0, :cond_0

    sget p0, Lcom/android/systemui/miplay/R$string;->deice_local:I

    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n        context.getStr\u2026string.deice_local)\n    }"

    :goto_0
    invoke-static {p0, p1}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getRoomName(Lc/f/d/a/j/o0;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n        deviceInfo.name\n    }"

    goto :goto_0

    :cond_1
    sget v0, Lcom/android/systemui/miplay/R$string;->miplay_device_full_name:I

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getRoomName(Lc/f/d/a/j/o0;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "{\n        context.getStr\u2026), deviceInfo.name)\n    }"

    goto :goto_0

    :goto_1
    return-object p0
.end method

.method public static final getGroupStereoId(Lcom/miui/miplay/audio/data/DeviceInfo;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    const-string v0, ""

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "groupId"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, p0

    :goto_0
    return-object v0
.end method

.method public static final getMacMd5(Lcom/miui/miplay/audio/data/DeviceInfo;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getBluetoothMac(Lcom/miui/miplay/audio/data/DeviceInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/HashUtils;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "MD5(getBluetoothMac())"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public static final getMiPlayDeviceIcon(Lcom/miui/miplay/audio/data/DeviceInfo;)I
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getMiPlayDeviceType(Lcom/miui/miplay/audio/data/DeviceInfo;)I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_default:I

    goto :goto_0

    :pswitch_0
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_surround:I

    goto :goto_0

    :pswitch_1
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_pad:I

    goto :goto_0

    :pswitch_2
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_watch:I

    goto :goto_0

    :pswitch_3
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_speaker_srceen:I

    goto :goto_0

    :cond_0
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_car:I

    goto :goto_0

    :cond_1
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_speaker:I

    goto :goto_0

    :cond_2
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_laptop:I

    goto :goto_0

    :cond_3
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_tv:I

    goto :goto_0

    :cond_4
    sget p0, Lcom/android/systemui/miplay/R$drawable;->ic_miplay_phone:I

    :goto_0
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final getMiPlayDeviceSubTypeStatName(Lcom/miui/miplay/audio/data/DeviceInfo;)Ljava/lang/String;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getMiPlayDeviceType(Lcom/miui/miplay/audio/data/DeviceInfo;)I

    move-result p0

    const/4 v0, 0x1

    const-string v1, "speaker"

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 v0, 0x4

    if-eq p0, v0, :cond_3

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const-string v1, "stereo"

    goto :goto_0

    :pswitch_1
    const-string v1, "pad"

    goto :goto_0

    :pswitch_2
    const-string v1, "watch"

    goto :goto_0

    :pswitch_3
    const-string v1, "screenspeaker"

    goto :goto_0

    :cond_0
    const-string v1, "pc"

    goto :goto_0

    :cond_1
    const-string v1, "tv"

    goto :goto_0

    :cond_2
    const-string v1, "phone"

    :cond_3
    :goto_0
    return-object v1

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static final getMiPlayDeviceType(Lcom/miui/miplay/audio/data/DeviceInfo;)I
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "miPlayDeviceType"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    return v0
.end method

.method public static final getRoomName(Lc/f/d/a/j/o0;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const-string v0, "roomName"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final getVIEW_PROPERTY_PROGRESS()Lmiuix/animation/property/ViewProperty;
    .locals 1

    sget-object v0, Lcom/android/systemui/MiPlayExtentionsKt;->VIEW_PROPERTY_PROGRESS:Lmiuix/animation/property/ViewProperty;

    return-object v0
.end method

.method public static final hasPlayingInfo(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z
    .locals 6

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/android/systemui/MiPlayDeviceMetaDataCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceMetaDataCache;

    invoke-virtual {v0, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    :goto_0
    move-object v0, v1

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/miui/miplay/audio/data/MediaMetaData;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/miui/miplay/audio/data/MediaMetaData;->getTitle()Ljava/lang/String;

    move-result-object v0

    :goto_1
    sget-object v2, Lcom/android/systemui/MiPlayDevicePlaybackStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDevicePlaybackStateCache;

    invoke-virtual {v2, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    :goto_2
    const/4 v2, 0x0

    if-nez p1, :cond_3

    move p1, v2

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_3
    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->b(I)I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x1

    if-eq v3, v4, :cond_5

    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->b(I)I

    move-result p1

    if-ne p1, v5, :cond_4

    goto :goto_4

    :cond_4
    move p1, v2

    goto :goto_5

    :cond_5
    :goto_4
    move p1, v5

    :goto_5
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    if-nez p1, :cond_9

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getType()I

    move-result p0

    if-eqz p0, :cond_9

    if-nez v1, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eq p0, v4, :cond_8

    :goto_6
    const/4 p0, 0x2

    if-nez v1, :cond_7

    goto :goto_7

    :cond_7
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p0, :cond_9

    :cond_8
    move v2, v5

    :cond_9
    :goto_7
    return v2
.end method

.method public static synthetic hasPlayingInfo$default(Lc/f/d/a/j/o0;Ljava/lang/Integer;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_0
    invoke-static {p0, p1}, Lcom/android/systemui/MiPlayExtentionsKt;->hasPlayingInfo(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static final isBluetoothDevice(Lc/f/d/a/j/o0;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getType()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final isBluetoothHeadset(Lc/f/d/a/j/o0;)Z
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "isHeadset"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    :goto_0
    return v0
.end method

.method public static final isBluetoothTv(Lc/f/d/a/j/o0;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    const-string v0, "deviceInfo"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isBluetoothTv(Lcom/miui/miplay/audio/data/DeviceInfo;)Z

    move-result p0

    return p0
.end method

.method public static final isBluetoothTv(Lcom/miui/miplay/audio/data/DeviceInfo;)Z
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "BluetoothClass"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/bluetooth/BluetoothClass;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0x110

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothClass;->getDeviceClass()I

    move-result p0

    if-ne v1, p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method public static final isDeviceConnecting(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z
    .locals 4

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    sget-object v1, Lcom/android/systemui/MediaTypeUtils;->INSTANCE:Lcom/android/systemui/MediaTypeUtils;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/MediaTypeUtils;->isAudioType(Ljava/lang/Integer;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    sget-object v1, Lcom/android/systemui/MiPlayDeviceConnectionStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceConnectionStateCache;

    invoke-virtual {v1, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/g;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lf/g;->c()Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/android/systemui/MiPlayDeviceConnectionStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceConnectionStateCache;

    invoke-virtual {v1, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/g;

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lf/g;->d()Ljava/lang/Object;

    move-result-object v1

    :goto_1
    move-object v2, v1

    check-cast v2, Ljava/lang/Integer;

    :goto_2
    if-nez v2, :cond_6

    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->a(I)I

    move-result v1

    goto :goto_3

    :cond_6
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_3
    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->b(I)I

    move-result p1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq p1, v2, :cond_7

    if-ne p1, v3, :cond_8

    :cond_7
    if-eq v1, v3, :cond_8

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isLocalSpeaker(Lc/f/d/a/j/o0;)Z

    move-result p0

    if-nez p0, :cond_8

    move v0, v3

    :cond_8
    return v0
.end method

.method public static synthetic isDeviceConnecting$default(Lc/f/d/a/j/o0;Ljava/lang/Integer;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_0
    invoke-static {p0, p1}, Lcom/android/systemui/MiPlayExtentionsKt;->isDeviceConnecting(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static final isDeviceDisconnecting(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    sget-object v1, Lcom/android/systemui/MediaTypeUtils;->INSTANCE:Lcom/android/systemui/MediaTypeUtils;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/MediaTypeUtils;->isAudioType(Ljava/lang/Integer;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    sget-object v1, Lcom/android/systemui/MiPlayDeviceConnectionStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceConnectionStateCache;

    invoke-virtual {v1, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/g;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lf/g;->c()Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/android/systemui/MiPlayDeviceConnectionStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceConnectionStateCache;

    invoke-virtual {v1, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/g;

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lf/g;->d()Ljava/lang/Object;

    move-result-object v1

    :goto_1
    move-object v2, v1

    check-cast v2, Ljava/lang/Integer;

    :goto_2
    if-nez v2, :cond_6

    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->a(I)I

    move-result v1

    goto :goto_3

    :cond_6
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_3
    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->b(I)I

    move-result p0

    if-eqz p0, :cond_7

    const/4 p1, 0x2

    if-ne p0, p1, :cond_8

    :cond_7
    const/4 p0, 0x4

    if-ne v1, p0, :cond_8

    const/4 v0, 0x1

    :cond_8
    return v0
.end method

.method public static synthetic isDeviceDisconnecting$default(Lc/f/d/a/j/o0;Ljava/lang/Integer;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_0
    invoke-static {p0, p1}, Lcom/android/systemui/MiPlayExtentionsKt;->isDeviceDisconnecting(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static final isGroupStereoDevice(Lcom/miui/miplay/audio/data/DeviceInfo;)Z
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "isGroupDevice"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    :goto_0
    return v0
.end method

.method public static final isLocalSpeaker(Lc/f/d/a/j/o0;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getType()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final isMiPlayDevice(Lc/f/d/a/j/o0;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->getType()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static final isMiPlayTv(Lc/f/d/a/j/o0;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    const-string v0, "deviceInfo"

    invoke-static {p0, v0}, Lf/t/d/l;->b(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isMiPlayTv(Lcom/miui/miplay/audio/data/DeviceInfo;)Z

    move-result p0

    return p0
.end method

.method public static final isMiPlayTv(Lcom/miui/miplay/audio/data/DeviceInfo;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->getMiPlayDeviceType(Lcom/miui/miplay/audio/data/DeviceInfo;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final isSelectedDevice(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    sget-object v1, Lcom/android/systemui/MediaTypeUtils;->INSTANCE:Lcom/android/systemui/MediaTypeUtils;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/MediaTypeUtils;->isAudioType(Ljava/lang/Integer;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    sget-object v1, Lcom/android/systemui/MiPlayDeviceConnectionStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceConnectionStateCache;

    invoke-virtual {v1, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/g;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Lf/g;->c()Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/android/systemui/MiPlayDeviceConnectionStateCache;->INSTANCE:Lcom/android/systemui/MiPlayDeviceConnectionStateCache;

    invoke-virtual {v1, p0}, Lcom/android/systemui/MiPlayDeviceInfoCache;->getLiveData(Lc/f/d/a/j/o0;)Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf/g;

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lf/g;->d()Ljava/lang/Object;

    move-result-object v1

    :goto_1
    move-object v2, v1

    check-cast v2, Ljava/lang/Integer;

    :goto_2
    if-nez v2, :cond_6

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->b()I

    move-result v1

    goto :goto_3

    :cond_6
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_3
    invoke-virtual {p0, p1}, Lc/f/d/a/j/o0;->b(I)I

    move-result p0

    const/4 p1, 0x3

    const/4 v2, 0x1

    if-eq p0, p1, :cond_7

    if-ne p0, v2, :cond_8

    :cond_7
    if-ne v1, v2, :cond_8

    move v0, v2

    :cond_8
    return v0
.end method

.method public static synthetic isSelectedDevice$default(Lc/f/d/a/j/o0;Ljava/lang/Integer;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_0
    invoke-static {p0, p1}, Lcom/android/systemui/MiPlayExtentionsKt;->isSelectedDevice(Lc/f/d/a/j/o0;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static final isTelevision(Lcom/miui/miplay/audio/data/DeviceInfo;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isBluetoothTv(Lcom/miui/miplay/audio/data/DeviceInfo;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/android/systemui/MiPlayExtentionsKt;->isMiPlayTv(Lcom/miui/miplay/audio/data/DeviceInfo;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static final isTv(Lc/f/d/a/j/o0;)Z
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lc/f/d/a/j/o0;->d()Lcom/miui/miplay/audio/data/DeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/miui/miplay/audio/data/DeviceInfo;->isTv()Z

    move-result p0

    return p0
.end method

.method public static final log(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "tag"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "msg"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "miplay"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method public static final sortByPriority(Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lc/f/d/a/j/o0;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    new-instance v0, Lcom/android/systemui/MiPlayExtentionsKt$sortByPriority$$inlined$sortBy$1;

    invoke-direct {v0}, Lcom/android/systemui/MiPlayExtentionsKt$sortByPriority$$inlined$sortBy$1;-><init>()V

    invoke-static {p0, v0}, Lf/o/o;->a(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_0
    return-void
.end method

.method public static final toMediator(Landroidx/lifecycle/MutableLiveData;)Landroidx/lifecycle/MediatorLiveData;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroidx/lifecycle/MutableLiveData<",
            "TT;>;)",
            "Landroidx/lifecycle/MediatorLiveData<",
            "TT;>;"
        }
    .end annotation

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroidx/lifecycle/MediatorLiveData;

    invoke-direct {v0}, Landroidx/lifecycle/MediatorLiveData;-><init>()V

    new-instance v1, Lc/a/b/f0;

    invoke-direct {v1, v0}, Lc/a/b/f0;-><init>(Landroidx/lifecycle/MediatorLiveData;)V

    invoke-virtual {v0, p0, v1}, Landroidx/lifecycle/MediatorLiveData;->addSource(Landroidx/lifecycle/LiveData;Landroidx/lifecycle/Observer;)V

    return-object v0
.end method

.method public static final toMediator$lambda-2$lambda-1(Landroidx/lifecycle/MediatorLiveData;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$this_apply"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method
