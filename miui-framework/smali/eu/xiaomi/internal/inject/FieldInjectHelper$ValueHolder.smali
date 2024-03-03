.class final Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;
.super Ljava/lang/Object;
.source "FieldInjectHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/xiaomi/internal/inject/FieldInjectHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ValueHolder"
.end annotation


# instance fields
.field private final mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mValue:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->mValue:Ljava/lang/Object;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public decrementCounter()I
    .registers 2

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v0

    return v0
.end method

.method public getValue()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->mValue:Ljava/lang/Object;

    return-object v0
.end method

.method public incrementCounter()I
    .registers 2

    iget-object v0, p0, Leu/xiaomi/internal/inject/FieldInjectHelper$ValueHolder;->mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    return v0
.end method
