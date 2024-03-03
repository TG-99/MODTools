.class public final Leu/xiaomi/internal/inject/FieldInfo;
.super Ljava/lang/Object;
.source "FieldInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Leu/xiaomi/internal/inject/FieldInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mClassName:Ljava/lang/String;

.field private final mName:Ljava/lang/String;

.field private final mType:Ljava/lang/String;

.field private final mValue:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Leu/xiaomi/internal/inject/FieldInfo$1;

    invoke-direct {v0}, Leu/xiaomi/internal/inject/FieldInfo$1;-><init>()V

    sput-object v0, Leu/xiaomi/internal/inject/FieldInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Leu/xiaomi/internal/inject/FieldInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Leu/xiaomi/internal/inject/FieldInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor <init>(Leu/xiaomi/internal/inject/FieldInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    iget-object v0, p1, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    iget-object v0, p1, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    iput-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    iget-object p1, p1, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    iput-object p1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    iput-object p2, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    iput-object p3, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    iput-object p4, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Leu/xiaomi/internal/inject/FieldInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Leu/xiaomi/internal/inject/FieldInfo;

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    iget-object v2, p1, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    iget-object v2, p1, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    iget-object v2, p1, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    iget-object p1, p1, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    const/4 v1, 0x1

    :cond_31
    return v1
.end method

.method public getField()Ljava/lang/reflect/Field;
    .registers 3

    :try_start_0
    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    :catch_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    sparse-switch v2, :sswitch_data_b0

    goto :goto_52

    :sswitch_c
    const-string v2, "float"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x4

    goto :goto_53

    :sswitch_16
    const-string v2, "array"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x6

    goto :goto_53

    :sswitch_20
    const-string v2, "long"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x3

    goto :goto_53

    :sswitch_2a
    const-string v2, "bool"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x1

    goto :goto_53

    :sswitch_34
    const-string v2, "int"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x2

    goto :goto_53

    :sswitch_3e
    const-string v2, "string"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    move v1, v3

    goto :goto_53

    :sswitch_48
    const-string v2, "double"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    const/4 v1, 0x5

    goto :goto_53

    :cond_52
    :goto_52
    const/4 v1, -0x1

    :goto_53
    packed-switch v1, :pswitch_data_ce

    goto :goto_af

    :pswitch_57
    new-instance v1, Lorg/json/JSONArray;

    iget-object v2, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-direct {v1, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v4, v2, [Ljava/lang/String;

    :goto_64
    if-ge v3, v2, :cond_6f

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_64

    :cond_6f
    move-object v0, v4

    goto :goto_af

    :pswitch_71
    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_af

    :pswitch_7c
    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_af

    :pswitch_87
    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    goto :goto_af

    :pswitch_92
    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_af

    :pswitch_9d
    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_af

    :pswitch_a8
    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_aa} :catch_ab

    goto :goto_af

    :catch_ab
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_af
    return-object v0

    :sswitch_data_b0
    .sparse-switch
        -0x4f08842f -> :sswitch_48
        -0x352a9fef -> :sswitch_3e
        0x197ef -> :sswitch_34
        0x2e3aea -> :sswitch_2a
        0x32c67c -> :sswitch_20
        0x58c7259 -> :sswitch_16
        0x5d0225c -> :sswitch_c
    .end sparse-switch

    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_a8
        :pswitch_9d
        :pswitch_92
        :pswitch_87
        :pswitch_7c
        :pswitch_71
        :pswitch_57
    .end packed-switch
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FieldInfo{mClassName=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', mName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', mType=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', mValue=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\'}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget-object p2, p0, Leu/xiaomi/internal/inject/FieldInfo;->mClassName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Leu/xiaomi/internal/inject/FieldInfo;->mName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Leu/xiaomi/internal/inject/FieldInfo;->mType:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Leu/xiaomi/internal/inject/FieldInfo;->mValue:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
