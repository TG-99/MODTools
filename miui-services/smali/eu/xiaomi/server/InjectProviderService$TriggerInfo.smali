.class final Leu/xiaomi/server/InjectProviderService$TriggerInfo;
.super Ljava/lang/Object;
.source "InjectProviderService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/xiaomi/server/InjectProviderService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TriggerInfo"
.end annotation


# instance fields
.field private final mFilters:[Leu/xiaomi/server/InjectProviderService$FilterInfo;

.field private final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Leu/xiaomi/server/InjectProviderService$FilterInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/xiaomi/server/InjectProviderService$TriggerInfo;->mName:Ljava/lang/String;

    iput-object p2, p0, Leu/xiaomi/server/InjectProviderService$TriggerInfo;->mFilters:[Leu/xiaomi/server/InjectProviderService$FilterInfo;

    return-void
.end method


# virtual methods
.method public getFilter(Ljava/lang/String;Ljava/lang/String;)Leu/xiaomi/server/InjectProviderService$FilterInfo;
    .registers 10

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService$TriggerInfo;->mFilters:[Leu/xiaomi/server/InjectProviderService$FilterInfo;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_36

    aget-object v3, v0, v2

    invoke-virtual {v3}, Leu/xiaomi/server/InjectProviderService$FilterInfo;->getType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Leu/xiaomi/server/InjectProviderService$FilterInfo;->getPattern()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_24

    :cond_1c
    if-eqz p1, :cond_33

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    :cond_24
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    if-eqz p2, :cond_33

    invoke-virtual {p2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_33

    :cond_32
    return-object v3

    :cond_33
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_36
    const/4 p1, 0x0

    return-object p1
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Leu/xiaomi/server/InjectProviderService$TriggerInfo;->mName:Ljava/lang/String;

    return-object v0
.end method
