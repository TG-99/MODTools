.class public final Lxa4;
.super Ljava/lang/Object;
.source "r8-map-id-1bff7581625143effd57ac0798e0b9b336d7bf32101928a795c6093adf9a91d0"

# interfaces
.implements Ljl0;


# instance fields
.field private final btnBackgroundColor:I

.field private final btnIconRes:Ljava/lang/Integer;

.field private final btnTextRes:I

.field private final details:Lv76;

.field private final isEnabled:Z

.field private final isPending:Z

.field private final isPurchased:Z

.field private final isSubscription:Z

.field private final onButtonClick:Lbt3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lbt3;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lv76;ZZZIILjava/lang/Integer;Lbt3;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv76;",
            "ZZZII",
            "Ljava/lang/Integer;",
            "Lbt3;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxa4;->details:Lv76;

    iput-boolean p2, p0, Lxa4;->isPurchased:Z

    iput-boolean p3, p0, Lxa4;->isPending:Z

    iput-boolean p4, p0, Lxa4;->isEnabled:Z

    iput p5, p0, Lxa4;->btnTextRes:I

    iput p6, p0, Lxa4;->btnBackgroundColor:I

    iput-object p7, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    iput-object p8, p0, Lxa4;->onButtonClick:Lbt3;

    iget-object p1, p1, Lv76;->d:Ljava/lang/String;

    const-string p2, "subs"

    invoke-static {p1, p2}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lxa4;->isSubscription:Z

    return-void
.end method

.method public static synthetic copy$default(Lxa4;Lv76;ZZZIILjava/lang/Integer;Lbt3;ILjava/lang/Object;)Lxa4;
    .locals 0

    and-int/lit8 p10, p9, 0x1

    if-eqz p10, :cond_0

    iget-object p1, p0, Lxa4;->details:Lv76;

    :cond_0
    and-int/lit8 p10, p9, 0x2

    if-eqz p10, :cond_1

    iget-boolean p2, p0, Lxa4;->isPurchased:Z

    :cond_1
    and-int/lit8 p10, p9, 0x4

    if-eqz p10, :cond_2

    iget-boolean p3, p0, Lxa4;->isPending:Z

    :cond_2
    and-int/lit8 p10, p9, 0x8

    if-eqz p10, :cond_3

    iget-boolean p4, p0, Lxa4;->isEnabled:Z

    :cond_3
    and-int/lit8 p10, p9, 0x10

    if-eqz p10, :cond_4

    iget p5, p0, Lxa4;->btnTextRes:I

    :cond_4
    and-int/lit8 p10, p9, 0x20

    if-eqz p10, :cond_5

    iget p6, p0, Lxa4;->btnBackgroundColor:I

    :cond_5
    and-int/lit8 p10, p9, 0x40

    if-eqz p10, :cond_6

    iget-object p7, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    :cond_6
    and-int/lit16 p9, p9, 0x80

    if-eqz p9, :cond_7

    iget-object p8, p0, Lxa4;->onButtonClick:Lbt3;

    :cond_7
    move-object p9, p7

    move-object p10, p8

    move p7, p5

    move p8, p6

    move p5, p3

    move p6, p4

    move-object p3, p1

    move p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p10}, Lxa4;->copy(Lv76;ZZZIILjava/lang/Integer;Lbt3;)Lxa4;

    move-result-object p0

    return-object p0
.end method

.method private final getFinalSubscriptionPricingPhase()Lt76;
    .locals 0

    iget-object p0, p0, Lxa4;->details:Lv76;

    iget-object p0, p0, Lv76;->h:Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lel1;->b1(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lu76;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lu76;->b:Lrb;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lrb;->b:Ljava/lang/Object;

    check-cast p0, Ljava/util/ArrayList;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lel1;->b1(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lt76;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getMonthlyEquivalentPrice()Ljava/lang/String;
    .locals 6

    invoke-direct {p0}, Lxa4;->getFinalSubscriptionPricingPhase()Lt76;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-wide v1, p0, Lt76;->b:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-wide/16 v4, 0x0

    cmp-long v1, v1, v4

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v3, v0

    :goto_0
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    :try_start_0
    iget-object p0, p0, Lt76;->c:Ljava/lang/String;

    invoke-static {p0}, Ljava/util/Currency;->getInstance(Ljava/lang/String;)Ljava/util/Currency;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1

    new-instance v3, Ljava/math/BigDecimal;

    invoke-direct {v3, v1, v2}, Ljava/math/BigDecimal;-><init>(J)V

    new-instance v1, Ljava/math/BigDecimal;

    const-wide/32 v4, 0xb71b00

    invoke-direct {v1, v4, v5}, Ljava/math/BigDecimal;-><init>(J)V

    const/4 v2, 0x6

    sget-object v4, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {v3, v1, v2, v4}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;ILjava/math/RoundingMode;)Ljava/math/BigDecimal;

    move-result-object v1

    invoke-virtual {p0}, Ljava/util/Currency;->getDefaultFractionDigits()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-ltz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v3, v0

    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_3
    const/4 v2, 0x2

    :goto_2
    const-string v3, "app_locale"

    :try_start_1
    sget-object v4, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v4, :cond_4

    invoke-interface {v4, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_4
    const-string v3, "prefs"

    invoke-static {v3}, Lpe4;->F(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/ClassCastException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :goto_3
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-static {v0}, Lxx3;->g(Ljava/lang/String;)Lis4;

    move-result-object v0

    invoke-virtual {v0}, Lis4;->a()Ljava/util/Locale;

    move-result-object v0

    goto :goto_5

    :cond_6
    :goto_4
    invoke-static {}, Lxx3;->h()Lis4;

    move-result-object v0

    invoke-virtual {v0}, Lis4;->a()Ljava/util/Locale;

    move-result-object v0

    :goto_5
    invoke-static {v0}, Ljava/text/NumberFormat;->getCurrencyInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/text/NumberFormat;->setCurrency(Ljava/util/Currency;)V

    invoke-virtual {v0, v2}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    invoke-virtual {v0, v2}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    invoke-virtual {v0, v1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_1
    :cond_7
    :goto_6
    return-object v0
.end method


# virtual methods
.method public final component1()Lv76;
    .locals 0

    iget-object p0, p0, Lxa4;->details:Lv76;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isPurchased:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isPending:Z

    return p0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isEnabled:Z

    return p0
.end method

.method public final component5()I
    .locals 0

    iget p0, p0, Lxa4;->btnTextRes:I

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lxa4;->btnBackgroundColor:I

    return p0
.end method

.method public final component7()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    return-object p0
.end method

.method public final component8()Lbt3;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lbt3;"
        }
    .end annotation

    iget-object p0, p0, Lxa4;->onButtonClick:Lbt3;

    return-object p0
.end method

.method public final copy(Lv76;ZZZIILjava/lang/Integer;Lbt3;)Lxa4;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv76;",
            "ZZZII",
            "Ljava/lang/Integer;",
            "Lbt3;",
            ")",
            "Lxa4;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lxa4;

    invoke-direct/range {p0 .. p8}, Lxa4;-><init>(Lv76;ZZZIILjava/lang/Integer;Lbt3;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lxa4;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lxa4;

    iget-object v1, p0, Lxa4;->details:Lv76;

    iget-object v3, p1, Lxa4;->details:Lv76;

    invoke-static {v1, v3}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lxa4;->isPurchased:Z

    iget-boolean v3, p1, Lxa4;->isPurchased:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lxa4;->isPending:Z

    iget-boolean v3, p1, Lxa4;->isPending:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-boolean v1, p0, Lxa4;->isEnabled:Z

    iget-boolean v3, p1, Lxa4;->isEnabled:Z

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lxa4;->btnTextRes:I

    iget v3, p1, Lxa4;->btnTextRes:I

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lxa4;->btnBackgroundColor:I

    iget v3, p1, Lxa4;->btnBackgroundColor:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    iget-object v3, p1, Lxa4;->btnIconRes:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object p0, p0, Lxa4;->onButtonClick:Lbt3;

    iget-object p1, p1, Lxa4;->onButtonClick:Lbt3;

    invoke-static {p0, p1}, Lpe4;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    return v2

    :cond_9
    return v0
.end method

.method public final getActionButtonText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lxa4;->btnTextRes:I

    const v1, 0x7f130434

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lxa4;->getDisplayTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const v0, 0x7f130435

    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    :cond_0
    const v1, 0x7f130547

    if-ne v0, v1, :cond_1

    invoke-virtual {p0, p1}, Lxa4;->getDisplayTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const v0, 0x7f130548

    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final getBtnBackgroundColor()I
    .locals 0

    iget p0, p0, Lxa4;->btnBackgroundColor:I

    return p0
.end method

.method public final getBtnIconRes()Ljava/lang/Integer;
    .locals 0

    iget-object p0, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    return-object p0
.end method

.method public final getBtnTextRes()I
    .locals 0

    iget p0, p0, Lxa4;->btnTextRes:I

    return p0
.end method

.method public getCopy()Ljl0;
    .locals 11

    const/16 v9, 0xff

    const/4 v10, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v10}, Lxa4;->copy$default(Lxa4;Lv76;ZZZIILjava/lang/Integer;Lbt3;ILjava/lang/Object;)Lxa4;

    move-result-object p0

    return-object p0
.end method

.method public final getDetails()Lv76;
    .locals 0

    iget-object p0, p0, Lxa4;->details:Lv76;

    return-object p0
.end method

.method public final getDisplayPrice(Landroid/content/Context;)Ljava/lang/CharSequence;
    .locals 4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, p0, Lxa4;->isSubscription:Z

    const-string v1, "---"

    if-nez v0, :cond_1

    iget-object p0, p0, Lxa4;->details:Lv76;

    invoke-virtual {p0}, Lv76;->a()Ls76;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Ls76;->a:Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    return-object v1

    :cond_1
    invoke-direct {p0}, Lxa4;->getFinalSubscriptionPricingPhase()Lt76;

    move-result-object p0

    if-eqz p0, :cond_3

    iget-object p0, p0, Lt76;->a:Ljava/lang/String;

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    move-object v1, p0

    :cond_3
    :goto_0
    sget-object p0, Lorg/swiftapps/swiftbackup/SwiftApp;->d:Lorg/swiftapps/swiftbackup/SwiftApp$Companion;

    const p0, 0x7f1305ce

    invoke-static {p0}, Ldj7;->g(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "app_locale"

    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Lcz4;->f:Landroid/content/SharedPreferences;

    if-eqz v3, :cond_4

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_4
    const-string v0, "prefs"

    invoke-static {v0}, Lpe4;->F(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {v2}, Lxx3;->g(Ljava/lang/String;)Lis4;

    move-result-object v0

    invoke-virtual {v0}, Lis4;->a()Ljava/util/Locale;

    move-result-object v0

    goto :goto_3

    :cond_6
    :goto_2
    invoke-static {}, Lxx3;->h()Lis4;

    move-result-object v0

    invoke-virtual {v0}, Lis4;->a()Ljava/util/Locale;

    move-result-object v0

    :goto_3
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-static {p1}, Lsz8;->A(Landroid/content/Context;)I

    move-result p1

    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v1, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    const-string v2, "/"

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p0

    const/16 v2, 0x11

    invoke-virtual {v0, v1, p1, p0, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method public final getDisplayTitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p0, p0, Lxa4;->isSubscription:Z

    if-eqz p0, :cond_0

    const p0, 0x7f130422

    goto :goto_0

    :cond_0
    const p0, 0x7f130420

    :goto_0
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final getDisplayTitleShort(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p0, p0, Lxa4;->isSubscription:Z

    if-eqz p0, :cond_0

    const p0, 0x7f130423

    goto :goto_0

    :cond_0
    const p0, 0x7f130421

    :goto_0
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public getItemId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lxa4;->details:Lv76;

    iget-object p0, p0, Lv76;->c:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final getMonthlyEquivalentText(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {p0}, Lxa4;->getMonthlyEquivalentPrice()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const v0, 0x7f1305cf

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final getOnButtonClick()Lbt3;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lbt3;"
        }
    .end annotation

    iget-object p0, p0, Lxa4;->onButtonClick:Lbt3;

    return-object p0
.end method

.method public final getSubtitle(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p0, p0, Lxa4;->isSubscription:Z

    if-eqz p0, :cond_0

    const p0, 0x7f130447

    goto :goto_0

    :cond_0
    const p0, 0x7f1303eb

    :goto_0
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final getSubtitleShort(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean p0, p0, Lxa4;->isSubscription:Z

    if-eqz p0, :cond_0

    const p0, 0x7f1300c5

    goto :goto_0

    :cond_0
    const p0, 0x7f1302f2

    :goto_0
    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lxa4;->details:Lv76;

    iget-object v0, v0, Lv76;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    mul-int/2addr v0, v1

    iget-boolean v2, p0, Lxa4;->isPurchased:Z

    invoke-static {v0, v1, v2}, Lfz5;->h(IIZ)I

    move-result v0

    iget-boolean v2, p0, Lxa4;->isPending:Z

    invoke-static {v0, v1, v2}, Lfz5;->h(IIZ)I

    move-result v0

    iget-boolean v2, p0, Lxa4;->isEnabled:Z

    invoke-static {v0, v1, v2}, Lfz5;->h(IIZ)I

    move-result v0

    iget v2, p0, Lxa4;->btnTextRes:I

    invoke-static {v2, v0, v1}, Leq3;->d(III)I

    move-result v0

    iget v2, p0, Lxa4;->btnBackgroundColor:I

    invoke-static {v2, v0, v1}, Leq3;->d(III)I

    move-result v0

    iget-object v2, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    mul-int/2addr v0, v1

    iget-object p0, p0, Lxa4;->onButtonClick:Lbt3;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    return v0
.end method

.method public final isEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isEnabled:Z

    return p0
.end method

.method public final isLifetime()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isSubscription:Z

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final isPending()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isPending:Z

    return p0
.end method

.method public final isPurchased()Z
    .locals 0

    iget-boolean p0, p0, Lxa4;->isPurchased:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lxa4;->details:Lv76;

    iget-boolean v1, p0, Lxa4;->isPurchased:Z

    iget-boolean v2, p0, Lxa4;->isPending:Z

    iget-boolean v3, p0, Lxa4;->isEnabled:Z

    iget v4, p0, Lxa4;->btnTextRes:I

    iget v5, p0, Lxa4;->btnBackgroundColor:I

    iget-object v6, p0, Lxa4;->btnIconRes:Ljava/lang/Integer;

    iget-object p0, p0, Lxa4;->onButtonClick:Lbt3;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "InAppItem(details="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", isPurchased="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isPending="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isEnabled="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", btnTextRes="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", btnBackgroundColor="

    const-string v1, ", btnIconRes="

    invoke-static {v7, v4, v0, v5, v1}, Lxs1;->s(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", onButtonClick="

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
