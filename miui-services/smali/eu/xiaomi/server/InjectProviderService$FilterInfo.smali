.class final Leu/xiaomi/server/InjectProviderService$FilterInfo;
.super Ljava/lang/Object;
.source "InjectProviderService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/xiaomi/server/InjectProviderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FilterInfo"
.end annotation


# instance fields
.field private final mFields:[Leu/xiaomi/internal/inject/FieldInfo;

.field private final mPattern:Ljava/lang/String;

.field private final mType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[Leu/xiaomi/internal/inject/FieldInfo;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/xiaomi/server/InjectProviderService$FilterInfo;->mType:Ljava/lang/String;

    iput-object p2, p0, Leu/xiaomi/server/InjectProviderService$FilterInfo;->mPattern:Ljava/lang/String;

    iput-object p3, p0, Leu/xiaomi/server/InjectProviderService$FilterInfo;->mFields:[Leu/xiaomi/internal/inject/FieldInfo;

    return-void
.end method


# virtual methods
.method public getFields()[Leu/xiaomi/internal/inject/FieldInfo;
    .registers 2

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService$FilterInfo;->mFields:[Leu/xiaomi/internal/inject/FieldInfo;

    return-object v0
.end method

.method public getPattern()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService$FilterInfo;->mPattern:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService$FilterInfo;->mType:Ljava/lang/String;

    return-object v0
.end method
