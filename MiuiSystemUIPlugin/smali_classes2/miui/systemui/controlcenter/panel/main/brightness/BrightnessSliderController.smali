.class public final Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;
.super Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;
.source ""

# interfaces
.implements Lmiui/systemui/controlcenter/panel/main/MainPanelContent;
.implements Landroidx/lifecycle/LifecycleOwner;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$Companion;,
        Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller<",
        "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
        ">;",
        "Lmiui/systemui/controlcenter/panel/main/MainPanelContent;",
        "Landroidx/lifecycle/LifecycleOwner;"
    }
.end annotation

.annotation runtime Lmiui/systemui/controlcenter/dagger/ControlCenterScope;
.end annotation


# static fields
.field public static final Companion:Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$Companion;

.field public static final TAG:Ljava/lang/String; = "RecyclerBrightness"

.field public static final TYPE_BRIGHTNESS_SLIDER:I = 0x4300a


# instance fields
.field public animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

.field public final bgExecutor:Ljava/util/concurrent/Executor;

.field public final controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

.field public final controlCenterWindowViewController:Ld/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;"
        }
    .end annotation
.end field

.field public final itemFactory:Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;

.field public final listItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;",
            ">;"
        }
    .end annotation
.end field

.field public listening:Z

.field public final mirrorLifecycle:Landroidx/lifecycle/LifecycleRegistry;

.field public final priority:I

.field public final rightOrLeft:Z

.field public final seekBarListener:Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$seekBarListener$1;

.field public final spanSize:I

.field public final type:I

.field public final uiExecutor:Ljava/util/concurrent/Executor;

.field public final windowViewLifecycle:Landroidx/lifecycle/Lifecycle;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$Companion;-><init>(Lf/t/d/g;)V

    sput-object v0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->Companion:Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$Companion;

    return-void
.end method

.method public constructor <init>(Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;Landroidx/lifecycle/Lifecycle;Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;Ljava/util/concurrent/Executor;Ljava/util/concurrent/Executor;Ld/a;)V
    .locals 1
    .param p1    # Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$WindowView;
        .end annotation
    .end param
    .param p2    # Landroidx/lifecycle/Lifecycle;
        .annotation runtime Lmiui/systemui/controlcenter/dagger/qualifiers/Qualifiers$ControlCenter;
        .end annotation
    .end param
    .param p5    # Ljava/util/concurrent/Executor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Background;
        .end annotation
    .end param
    .param p6    # Ljava/util/concurrent/Executor;
        .annotation runtime Lmiui/systemui/dagger/qualifiers/Main;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;",
            "Landroidx/lifecycle/Lifecycle;",
            "Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/concurrent/Executor;",
            "Ld/a<",
            "Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;",
            ">;)V"
        }
    .end annotation

    const-string v0, "windowView"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowViewLifecycle"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterController"

    invoke-static {p3, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemFactory"

    invoke-static {p4, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bgExecutor"

    invoke-static {p5, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uiExecutor"

    invoke-static {p6, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "controlCenterWindowViewController"

    invoke-static {p7, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$Controller;-><init>(Landroid/view/View;Landroidx/lifecycle/Lifecycle;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->windowViewLifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object p3, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    iput-object p4, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->itemFactory:Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;

    iput-object p5, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->bgExecutor:Ljava/util/concurrent/Executor;

    iput-object p6, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->uiExecutor:Ljava/util/concurrent/Executor;

    iput-object p7, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->controlCenterWindowViewController:Ld/a;

    new-instance p2, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {p2, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->mirrorLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    new-instance p2, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-direct {p2}, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;-><init>()V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    new-instance p2, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$seekBarListener$1;

    invoke-direct {p2, p0, p1}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$seekBarListener$1;-><init>(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewImpl;)V

    iput-object p2, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->seekBarListener:Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$seekBarListener$1;

    const p1, 0x4300a

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->type:I

    const/4 p1, 0x1

    iput p1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->spanSize:I

    const/16 p2, 0x1f

    iput p2, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->priority:I

    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->rightOrLeft:Z

    new-array p1, p1, [Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;

    const/4 p2, 0x0

    aput-object p0, p1, p2

    invoke-static {p1}, Lf/o/k;->a([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->listItems:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$getControlCenterController$p(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;)Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    return-object p0
.end method

.method public static final synthetic access$getMirrorLifecycle$p(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;)Landroidx/lifecycle/LifecycleRegistry;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->mirrorLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public static final synthetic access$updateIconProgress(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;)V
    .locals 0

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->updateIconProgress()V

    return-void
.end method

.method private final checkRestrictionAndSetEnabled()V
    .locals 2

    iget-object v0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->bgExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lh/a/e/a/d/g/b;

    invoke-direct {v1, p0}, Lh/a/e/a/d/g/b;-><init>(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final checkRestrictionAndSetEnabled$lambda-5(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;)V
    .locals 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->controlCenterWindowViewController:Ld/a;

    invoke-interface {v1}, Ld/a;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;

    invoke-virtual {v1}, Lmiui/systemui/controlcenter/windowview/ControlCenterWindowViewController;->getCurrentUserId()I

    move-result v1

    const-string v2, "no_config_brightness"

    invoke-static {v0, v2, v1}, Lc/a/a/b;->a(Landroid/content/Context;Ljava/lang/String;I)Lc/a/a/a$a;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "RecyclerBrightness"

    const-string v2, "brightness control is blocked, device is managed by admin!"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->uiExecutor:Ljava/util/concurrent/Executor;

    new-instance v2, Lh/a/e/a/d/g/a;

    invoke-direct {v2, p0, v0}, Lh/a/e/a/d/g/a;-><init>(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;Lc/a/a/a$a;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static final checkRestrictionAndSetEnabled$lambda-5$lambda-4(Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;Lc/a/a/a$a;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setEnforcedAdmin(Lc/a/a/a$a;)V

    :goto_0
    return-void
.end method

.method private final getBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->controlCenterController:Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/ControlCenterController;->provideBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;

    move-result-object p0

    return-object p0
.end method

.method private final getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;
    .locals 1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSliderHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    sget v0, Lmiui/systemui/controlcenter/R$id;->slider:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    :goto_0
    return-object v0
.end method

.method private final getSliderHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;
    .locals 1

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem$SimpleController;->getHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;

    move-result-object p0

    instance-of v0, p0, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    if-eqz v0, :cond_0

    check-cast p0, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final updateIconB()V
    .locals 4

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSliderHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    sget v1, Lmiui/systemui/controlcenter/R$id;->icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lmiui/systemui/widget/ImageView;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    sget-object v1, Lmiui/systemui/animation/drawable/SVGUtilsExt;->INSTANCE:Lmiui/systemui/animation/drawable/SVGUtilsExt;

    invoke-virtual {v1}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getSupportVectorDrawableParams()Z

    move-result v1

    if-eqz v1, :cond_6

    sget v1, Lmiui/systemui/controlcenter/R$drawable;->ic_brightness_slider_animate_icon:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    check-cast v1, Landroid/graphics/drawable/AnimatedVectorDrawable;

    goto :goto_0

    :cond_3
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v1}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getAnimatorSetCompat(Landroid/graphics/drawable/AnimatedVectorDrawable;)Landroid/animation/AnimatorSet;

    move-result-object v3

    :goto_1
    if-nez v3, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-virtual {v1}, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;->clearDrawableParams()V

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lmiui/systemui/controlcenter/R$color;->toggle_slider_icon_color:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getColor(I)I

    move-result v0

    invoke-static {v3, v1, v0}, Lmiui/systemui/animation/drawable/SVGUtils;->analyzeAnimator(Landroid/animation/Animator;Lmiui/systemui/animation/drawable/VectorDrawableSetParams;I)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->updateIconProgress()V

    goto :goto_2

    :cond_6
    sget p0, Lmiui/systemui/controlcenter/R$drawable;->ic_brightness_slider:I

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_2
    return-void
.end method

.method private final updateIconProgress()V
    .locals 5

    sget-object v0, Lmiui/systemui/animation/drawable/SVGUtilsExt;->INSTANCE:Lmiui/systemui/animation/drawable/SVGUtilsExt;

    invoke-virtual {v0}, Lmiui/systemui/animation/drawable/SVGUtilsExt;->getSupportVectorDrawableParams()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->animateIconParams:Lmiui/systemui/animation/drawable/VectorDrawableSetParams;

    sget-object v2, Lmiui/systemui/util/MiuiMathUtils;->INSTANCE:Lmiui/systemui/util/MiuiMathUtils;

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->getMin()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getMax()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->getValue()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v2, v3, v4, v0}, Lmiui/systemui/util/MiuiMathUtils;->lerpInv(FFF)F

    move-result v0

    invoke-virtual {v1, v0}, Lmiui/systemui/animation/drawable/VectorDrawableSetParams;->setFraction(F)V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSliderHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    sget v0, Lmiui/systemui/controlcenter/R$id;->icon:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lmiui/systemui/widget/ImageView;

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lmiui/systemui/widget/ImageView;->invalidate()V

    :goto_0
    return-void
.end method


# virtual methods
.method public applyPayload(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->applyPayload(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Ljava/lang/Object;)V

    return-void
.end method

.method public available(Z)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public available(ZLmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;)Z
    .locals 1

    const-string v0, "mode"

    invoke-static {p2, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->available(Z)Z

    move-result p0

    const/4 p1, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    sget-object p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p0, p0, p2

    if-eq p0, v0, :cond_1

    const/4 p2, 0x2

    if-eq p0, p2, :cond_1

    const/4 p2, 0x3

    if-ne p0, p2, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    new-instance p0, Lf/e;

    invoke-direct {p0}, Lf/e;-><init>()V

    throw p0

    :cond_1
    move p0, v0

    :goto_0
    if-eqz p0, :cond_2

    move p1, v0

    :cond_2
    return p1
.end method

.method public createViewHolder(Landroid/view/ViewGroup;I)Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;
    .locals 2

    const-string v0, "parent"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x4300a

    if-eq p2, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    invoke-static {}, Lmiui/systemui/controlcenter/panel/main/qs/QSRecord;->MVCCStyle()Z

    move-result v0

    if-nez v0, :cond_mvccstyle

    invoke-static {}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->multipleTiles()Z

    move-result v0

    if-nez v0, :cond_4tiles

    const-string v0, "toggle_slider_brightness_view"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_4tiles
    const-string v0, "toggle_slider_brightness_view"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_mvccstyle
    invoke-static {}, Lmiui/systemui/controlcenter/qs/QSController$cardStyleTileSpecs$2;->multipleTiles()Z

    move-result v0

    if-nez v0, :cond_3tiles
    const-string v0, "toggle_slider_brightness_view_v2tiles"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    goto :goto_setup

    :cond_3tiles
    const-string v0, "toggle_slider_brightness_view_v3tiles"

    invoke-static {v0}, Landroid/preference/SettingsHelper;->getLayoutIdentifier(Ljava/lang/String;)I

    move-result v0

    :goto_setup
    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Lmiui/systemui/controlcenter/widget/ToggleSliderView;

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->itemFactory:Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;

    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder$Factory;->create(Lmiui/systemui/controlcenter/widget/ToggleSliderView;)Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "null cannot be cast to non-null type miui.systemui.controlcenter.widget.ToggleSliderView"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public bridge synthetic getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    invoke-virtual {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getLifecycle()Landroidx/lifecycle/LifecycleRegistry;

    move-result-object p0

    return-object p0
.end method

.method public getLifecycle()Landroidx/lifecycle/LifecycleRegistry;
    .locals 0

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->mirrorLifecycle:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public getListItems()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->listItems:Ljava/util/List;

    return-object p0
.end method

.method public getListening()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->listening:Z

    return p0
.end method

.method public getPriority()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->priority:I

    return p0
.end method

.method public getRightOrLeft()Z
    .locals 0

    iget-boolean p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->rightOrLeft:Z

    return p0
.end method

.method public getSpanSize()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->spanSize:I

    return p0
.end method

.method public getType()I
    .locals 0

    iget p0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->type:I

    return p0
.end method

.method public moveElement(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->moveElement(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)Z

    move-result p0

    return p0
.end method

.method public onBindViewHolder()V
    .locals 3

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;->setToggleSliderBase(Lcom/android/systemui/plugins/miui/controlcenter/ToggleSliderBase;)V

    iget-object v1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->seekBarListener:Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController$seekBarListener$1;

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v0}, Landroid/widget/SeekBar;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$string;->accessibility_brightness:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setContentDescription(Ljava/lang/String;)V

    :goto_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->updateIconB()V

    return-void
.end method

.method public onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onBindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public onConfigurationChanged(I)V
    .locals 3

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->textsChanged(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lmiui/systemui/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lmiui/systemui/controlcenter/R$string;->accessibility_brightness:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setContentDescription(Ljava/lang/String;)V

    :cond_1
    :goto_0
    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->colorsChanged(I)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lmiui/systemui/controlcenter/ConfigUtils;->INSTANCE:Lmiui/systemui/controlcenter/ConfigUtils;

    invoke-virtual {v0, p1}, Lmiui/systemui/controlcenter/ConfigUtils;->blurChanged(I)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->updateIconB()V

    :cond_3
    return-void
.end method

.method public onDestroy()V
    .locals 1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;->setToggleSliderBase(Lcom/android/systemui/plugins/miui/controlcenter/ToggleSliderBase;)V

    return-void
.end method

.method public onExpandChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onExpandChange(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;F)V

    return-void
.end method

.method public onSpreadChange(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;FFFZ)V
    .locals 1

    const-string v0, "holder"

    invoke-static {p1, v0}, Lf/t/d/l;->c(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->setSpreadTransY(F)V

    const/high16 p2, 0x3f800000    # 1.0f

    if-eqz p5, :cond_0

    move v0, p2

    goto :goto_0

    :cond_0
    move v0, p3

    :goto_0
    invoke-virtual {p1, v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->setSpreadAlpha(F)V

    if-eqz p5, :cond_1

    move v0, p2

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    invoke-virtual {p1, v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->setSpreadScale(F)V

    invoke-virtual {p1, p4}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->setScaleFactor(F)V

    invoke-virtual {p1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->onFrameCallback()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSliderHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object p0

    if-nez p0, :cond_2

    goto :goto_3

    :cond_2
    if-eqz p5, :cond_3

    cmpg-float p1, p3, p2

    if-gez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_2

    :cond_3
    const/4 p1, 0x0

    :goto_2
    invoke-virtual {p0, p1}, Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;->setInMirror(Z)V

    :goto_3
    return-void
.end method

.method public onStart()V
    .locals 3

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSliderHolder()Lmiui/systemui/controlcenter/panel/main/recyclerview/ToggleSliderViewHolder;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;->getAttached$miui_controlcenter_release()Z

    move-result v0

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p0, v2}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->setListening(Z)V

    :cond_2
    return-void
.end method

.method public onStop()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->setListening(Z)V

    return-void
.end method

.method public onUnbindViewHolder()V
    .locals 2

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getSlider()Lmiui/systemui/controlcenter/widget/VerticalSeekBar;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Lmiui/systemui/controlcenter/widget/VerticalSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :goto_0
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;

    move-result-object p0

    invoke-interface {p0, v1}, Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;->setToggleSliderBase(Lcom/android/systemui/plugins/miui/controlcenter/ToggleSliderBase;)V

    return-void
.end method

.method public onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->onUnbindViewHolder(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;)V

    return-void
.end method

.method public setListening(Z)V
    .locals 1

    iget-boolean v0, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->listening:Z

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->listening:Z

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->checkRestrictionAndSetEnabled()V

    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;->registerCallbacks()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lmiui/systemui/controlcenter/panel/main/brightness/BrightnessSliderController;->getBrightnessController()Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/systemui/plugins/miui/controlcenter/BrightnessControllerBase;->unregisterCallbacks()V

    :goto_0
    return-void
.end method

.method public updateConfiguration(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Landroid/content/res/Configuration;)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2, p3}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->updateConfiguration(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Landroid/content/res/Configuration;)V

    return-void
.end method

.method public updateMode(Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;Z)V
    .locals 0
    .annotation build Landroidx/annotation/CallSuper;
    .end annotation

    invoke-static {p0, p1, p2, p3, p4}, Lmiui/systemui/controlcenter/panel/main/MainPanelContent$DefaultImpls;->updateMode(Lmiui/systemui/controlcenter/panel/main/MainPanelContent;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelItemViewHolder;Lmiui/systemui/controlcenter/panel/main/recyclerview/MainPanelListItem;Lmiui/systemui/controlcenter/panel/main/MainPanelModeController$MainPanelMode;Z)V

    return-void
.end method
