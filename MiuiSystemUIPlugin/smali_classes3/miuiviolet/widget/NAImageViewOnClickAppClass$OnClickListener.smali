.class Lmiuiviolet/widget/NAImageViewOnClickAppClass$OnClickListener;
.super Ljava/lang/Object;
.source "NAImageViewOnClickAppClass.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lmiuiviolet/widget/NAImageViewOnClickAppClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x20
    name = "OnClickListener"
.end annotation


# instance fields
.field private final this$0:Lmiuiviolet/widget/NAImageViewOnClickAppClass;


# direct methods
.method constructor <init>(Lmiuiviolet/widget/NAImageViewOnClickAppClass;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass$OnClickListener;->this$0:Lmiuiviolet/widget/NAImageViewOnClickAppClass;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass$OnClickListener;->this$0:Lmiuiviolet/widget/NAImageViewOnClickAppClass;

    invoke-virtual {v0}, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->nabilKlik()V

    return-void
.end method
