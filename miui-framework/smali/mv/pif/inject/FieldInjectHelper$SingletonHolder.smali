.class final Lmv/pif/inject/FieldInjectHelper$SingletonHolder;
.super Ljava/lang/Object;
.source "FieldInjectHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmv/pif/inject/FieldInjectHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SingletonHolder"
.end annotation


# static fields
.field private static final INSTANCE:Lmv/pif/inject/FieldInjectHelper;


# direct methods
.method static bridge synthetic -$$Nest$sfgetINSTANCE()Lmv/pif/inject/FieldInjectHelper;
    .registers 1

    sget-object v0, Lmv/pif/inject/FieldInjectHelper$SingletonHolder;->INSTANCE:Lmv/pif/inject/FieldInjectHelper;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lmv/pif/inject/FieldInjectHelper;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmv/pif/inject/FieldInjectHelper;-><init>(Lmv/pif/inject/FieldInjectHelper-IA;)V

    sput-object v0, Lmv/pif/inject/FieldInjectHelper$SingletonHolder;->INSTANCE:Lmv/pif/inject/FieldInjectHelper;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
