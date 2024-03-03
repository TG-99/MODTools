.class final Leu/xiaomi/internal/inject/FieldInjectHelper$SingletonHolder;
.super Ljava/lang/Object;
.source "FieldInjectHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/xiaomi/internal/inject/FieldInjectHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SingletonHolder"
.end annotation


# static fields
.field private static final INSTANCE:Leu/xiaomi/internal/inject/FieldInjectHelper;


# direct methods
.method static bridge synthetic -$$Nest$sfgetINSTANCE()Leu/xiaomi/internal/inject/FieldInjectHelper;
    .registers 1

    sget-object v0, Leu/xiaomi/internal/inject/FieldInjectHelper$SingletonHolder;->INSTANCE:Leu/xiaomi/internal/inject/FieldInjectHelper;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Leu/xiaomi/internal/inject/FieldInjectHelper;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Leu/xiaomi/internal/inject/FieldInjectHelper;-><init>(Leu/xiaomi/internal/inject/FieldInjectHelper-IA;)V

    sput-object v0, Leu/xiaomi/internal/inject/FieldInjectHelper$SingletonHolder;->INSTANCE:Leu/xiaomi/internal/inject/FieldInjectHelper;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
