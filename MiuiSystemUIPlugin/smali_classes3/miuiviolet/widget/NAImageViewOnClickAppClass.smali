.class public Lmiuiviolet/widget/NAImageViewOnClickAppClass;
.super Landroid/widget/ImageView;
.source "NAImageViewOnClickAppClass.java"


# instance fields
.field nabilaba_app:Ljava/lang/String;

.field nabilaba_class:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    new-instance v1, Ljava/lang/String;

    const-string v3, "bmFiaWxhYmFfdG9hcHA="

    invoke-static {v3, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([B)V

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->nabilaba_app:Ljava/lang/String;

    new-instance v1, Ljava/lang/String;

    const-string v3, "bmFiaWxhYmFfdG9jbGFzcw=="

    invoke-static {v3, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/String;-><init>([B)V

    invoke-interface {p2, v0, v1}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->nabilaba_class:Ljava/lang/String;

    new-instance v0, Lmiuiviolet/widget/NAImageViewOnClickAppClass$OnClickListener;

    invoke-direct {v0, p0}, Lmiuiviolet/widget/NAImageViewOnClickAppClass$OnClickListener;-><init>(Lmiuiviolet/widget/NAImageViewOnClickAppClass;)V

    invoke-virtual {p0, v0}, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public nabilKlik()V
    .locals 5

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const v3, 0x10000000

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->nabilaba_app:Ljava/lang/String;

    iget-object v2, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->nabilaba_class:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v4, p0, Lmiuiviolet/widget/NAImageViewOnClickAppClass;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v1, "statusbar"

    invoke-virtual {v4, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/StatusBarManager;

    invoke-virtual {v0}, Landroid/app/StatusBarManager;->collapsePanels()V

    return-void
.end method
