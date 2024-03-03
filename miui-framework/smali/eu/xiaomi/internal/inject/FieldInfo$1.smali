.class Leu/xiaomi/internal/inject/FieldInfo$1;
.super Ljava/lang/Object;
.source "FieldInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/xiaomi/internal/inject/FieldInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Leu/xiaomi/internal/inject/FieldInfo;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Leu/xiaomi/internal/inject/FieldInfo;
    .registers 4

    new-instance v0, Leu/xiaomi/internal/inject/FieldInfo;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Leu/xiaomi/internal/inject/FieldInfo;-><init>(Landroid/os/Parcel;Leu/xiaomi/internal/inject/FieldInfo-IA;)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Leu/xiaomi/internal/inject/FieldInfo$1;->createFromParcel(Landroid/os/Parcel;)Leu/xiaomi/internal/inject/FieldInfo;

    move-result-object p1

    return-object p1
.end method

.method public newArray(I)[Leu/xiaomi/internal/inject/FieldInfo;
    .registers 2

    new-array p1, p1, [Leu/xiaomi/internal/inject/FieldInfo;

    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Leu/xiaomi/internal/inject/FieldInfo$1;->newArray(I)[Leu/xiaomi/internal/inject/FieldInfo;

    move-result-object p1

    return-object p1
.end method
