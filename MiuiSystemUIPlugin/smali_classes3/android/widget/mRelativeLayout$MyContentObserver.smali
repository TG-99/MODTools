.class Landroid/widget/mRelativeLayout$MyContentObserver;
.super Landroid/database/ContentObserver;
.source "mRelativeLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/mRelativeLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyContentObserver"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/widget/mRelativeLayout;


# direct methods
.method public constructor <init>(Landroid/widget/mRelativeLayout;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/widget/mRelativeLayout$MyContentObserver;->onChange(ZLandroid/net/Uri;)V

    return-void
.end method

.method public onChange(ZLandroid/net/Uri;)V
    .locals 4

    const/4 v3, 0x0

    iget-object v0, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    iget-object v0, v0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    iget-object v0, v0, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    iget-object v1, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    iget-object v1, v1, Landroid/widget/mRelativeLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    iget-object v2, v2, Landroid/widget/mRelativeLayout;->PaddingKey:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/mRelativeLayout;->setPadding(IIII)V

    :cond_0
    iget-object v0, p0, Landroid/widget/mRelativeLayout$MyContentObserver;->this$0:Landroid/widget/mRelativeLayout;

    invoke-virtual {v0}, Landroid/widget/mRelativeLayout;->setVis()V

    return-void
.end method
