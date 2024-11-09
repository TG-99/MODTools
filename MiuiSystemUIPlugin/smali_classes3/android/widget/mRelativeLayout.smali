.class public Landroid/widget/mRelativeLayout;
.super Landroid/widget/RelativeLayout;
.source "mRelativeLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/widget/mRelativeLayout$MyContentObserver;
    }
.end annotation


# instance fields
.field PaddingKey:Ljava/lang/String;

.field VisiblyKey:Ljava/lang/String;

.field VisiblyValue:Ljava/lang/String;

.field mContext:Landroid/content/Context;

.field mParamAttributeSet:Landroid/util/AttributeSet;

.field myObserver:Landroid/widget/mRelativeLayout$MyContentObserver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    const/4 v4, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, ""

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyValue:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    iput-object p1, p0, Landroid/widget/mRelativeLayout;->mContext:Landroid/content/Context;

    iput-object p2, p0, Landroid/widget/mRelativeLayout;->mParamAttributeSet:Landroid/util/AttributeSet;

    new-instance v0, Landroid/widget/mRelativeLayout$MyContentObserver;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Landroid/widget/mRelativeLayout$MyContentObserver;-><init>(Landroid/widget/mRelativeLayout;Landroid/os/Handler;)V

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->myObserver:Landroid/widget/mRelativeLayout$MyContentObserver;

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->mParamAttributeSet:Landroid/util/AttributeSet;

    if-eqz v0, :cond_5

    const-string v0, "VisiblyKey"

    invoke-interface {p2, v2, v0}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, ""

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    :cond_1
    const-string v0, "VisiblyValue"

    invoke-interface {p2, v2, v0}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyValue:Ljava/lang/String;

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyValue:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyValue:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    const-string v0, "1"

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyValue:Ljava/lang/String;

    :cond_3
    const-string v0, "PaddingKey"

    invoke-interface {p2, v2, v0}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5

    :cond_4
    const-string v0, ""

    iput-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    :cond_5
    iget-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Landroid/widget/mRelativeLayout;->myObserver:Landroid/widget/mRelativeLayout$MyContentObserver;

    invoke-virtual {v0, v1, v4, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    invoke-virtual {p0}, Landroid/widget/mRelativeLayout;->setVis()V

    :cond_6
    iget-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Landroid/widget/mRelativeLayout;->myObserver:Landroid/widget/mRelativeLayout$MyContentObserver;

    invoke-virtual {v0, v1, v4, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v3, v0, v3, v3}, Landroid/widget/mRelativeLayout;->setPadding(IIII)V

    :cond_7
    return-void
.end method


# virtual methods
.method setVis()V
    .locals 3

    iget-object v0, p0, Landroid/widget/mRelativeLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/mRelativeLayout;->VisiblyKey:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/mRelativeLayout;->VisiblyValue:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/mRelativeLayout;->setVisibility(I)V

    :goto_0
    return-void

    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/mRelativeLayout;->setVisibility(I)V

    goto :goto_0
.end method
