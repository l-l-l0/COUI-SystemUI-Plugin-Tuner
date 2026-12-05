.class public final Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;
.super Ljava/lang/Object;
.source "go/retraceme 777fc5197934b5583aa5fdc1722c105944f842fb970c6a9ffafbccbc8d2eef9f"


# static fields
.field public static final Companion:Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper$Companion;

.field private static final TAG:Ljava/lang/String; = "CapsuleBackgroundHelper"


# instance fields
.field private final capsuleBlurCornerParams:Lcom/oplus/systemui/notification/lockscreen/capsule/metaball/CapsuleBlurCornerParams;

.field private final conicConerParam:Lcom/oplus/posteffect/params/CornerParams;

.field private final context:Landroid/content/Context;

.field private final g2ConerParam:Lcom/oplus/posteffect/params/CornerParams;

.field public isImmersiveState:Z

.field private final materialColorManager$delegate:Lkotlin/Lazy;

.field private final oplusPanoramicAodRepository:Lcom/oplus/systemui/notification/aod/OplusPanoramicAodRepository;

.field public pathProvider:Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;

.field public final scrimColor:I

.field private final scrimPaint:Landroid/graphics/Paint;

.field private sharedBgManager:Lcom/oplus/systemui/notification/lockscreen/capsule/background/CapsuleShardBackgroundDrawableManager;

.field private smoothSharedViewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

.field public final viewBlurManager:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

.field private viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper$Companion;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->Companion:Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->context:Landroid/content/Context;

    const-class v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    sget-object v1, Lcom/android/systemui/DependencyEx;->sDependency:Lcom/android/systemui/DependencyEx;

    invoke-virtual {v1, v0}, Lcom/android/systemui/DependencyEx;->getDependency(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurManager:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    new-instance v0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->materialColorManager$delegate:Lkotlin/Lazy;

    const-class v0, Lcom/oplus/systemui/notification/aod/OplusPanoramicAodRepository;

    sget-object v1, Lcom/android/systemui/DependencyEx;->sDependency:Lcom/android/systemui/DependencyEx;

    invoke-virtual {v1, v0}, Lcom/android/systemui/DependencyEx;->getDependency(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/notification/aod/OplusPanoramicAodRepository;

    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->oplusPanoramicAodRepository:Lcom/oplus/systemui/notification/aod/OplusPanoramicAodRepository;

    new-instance v0, Lcom/oplus/systemui/notification/lockscreen/capsule/metaball/CapsuleBlurCornerParams;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->capsuleBlurCornerParams:Lcom/oplus/systemui/notification/lockscreen/capsule/metaball/CapsuleBlurCornerParams;

    const v0, 0x7f060167

    invoke-virtual {p1, v0}, Landroid/content/Context;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimColor:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimPaint:Landroid/graphics/Paint;

    sget-object p1, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->INSTANCE:Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;

    sget-object v0, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->INSTANCE:Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;

    invoke-virtual {v0}, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->getDefaultRadius()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->createCapsuleCornerParams(F)Lcom/oplus/posteffect/params/CornerParams;

    move-result-object v1

    iput-object v1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->g2ConerParam:Lcom/oplus/posteffect/params/CornerParams;

    invoke-virtual {v0}, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->getDefaultRadius()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->createMetaBallsCornerParams(F)Lcom/oplus/posteffect/params/CornerParams;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->conicConerParam:Lcom/oplus/posteffect/params/CornerParams;

    return-void
.end method

.method private final getMaterialColorManager()Lcom/oplus/systemui/notification/color/MaterialColorManager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->materialColorManager$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/notification/color/MaterialColorManager;

    return-object p0
.end method


# virtual methods
.method public final drawCapsuleBg(Landroid/view/View;Landroid/graphics/Canvas;)V
    .registers 7

    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    move-result p1

    :try_start_4
    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->pathProvider:Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;

    const/4 v1, 0x0

    if-nez v0, :cond_a

    move-object v0, v1

    :cond_a
    invoke-virtual {v0}, Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;->getClipRect()Landroid/graphics/Rect;

    move-result-object v0

    sget-object v2, Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleBlurHelper;->INSTANCE:Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleBlurHelper;

    iget-object v3, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->context:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleBlurHelper;->userNormalDrawable(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_33

    iget-object v2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v2, :cond_23

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurType()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;

    move-result-object v2

    goto :goto_24

    :catchall_21
    move-exception p0

    goto :goto_81

    :cond_23
    move-object v2, v1

    :goto_24
    sget-object v3, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_33

    iget-object v2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v2, :cond_33

    invoke-virtual {v2, v3}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;)V

    :cond_33
    iget-object v2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->smoothSharedViewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v2, :cond_3d

    invoke-virtual {v2, v1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-nez v2, :cond_47

    :cond_3d
    iget-object v2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v2, :cond_46

    invoke-virtual {v2, v1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_47

    :cond_46
    move-object v2, v1

    :cond_47
    :goto_47
    if-eqz v2, :cond_50

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    invoke-virtual {v2, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_7a

    :cond_50
    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->pathProvider:Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;

    if-nez v0, :cond_55

    move-object v0, v1

    :cond_55
    invoke-virtual {v0}, Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;->getClipPath()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->getBackgroundColor()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    if-lez v0, :cond_7a

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->pathProvider:Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;

    if-nez v0, :cond_70

    goto :goto_71

    :cond_70
    move-object v1, v0

    :goto_71
    invoke-virtual {v1}, Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;->getClipPath()Landroid/graphics/Path;

    move-result-object v0

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0, p0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_7a
    :goto_7a
    invoke-virtual {p2}, Landroid/graphics/Canvas;->restore()V
    :try_end_7d
    .catchall {:try_start_4 .. :try_end_7d} :catchall_21

    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void

    :goto_81
    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw p0
.end method

.method public final enablePathProvider(ZZ)Z
    .registers 5

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v1

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->capsuleBlurCornerParams:Lcom/oplus/systemui/notification/lockscreen/capsule/metaball/CapsuleBlurCornerParams;

    invoke-virtual {p0, v1, p1}, Lcom/oplus/systemui/notification/lockscreen/capsule/metaball/CapsuleBlurCornerParams;->updateBlurDrawableCornerParams(Lcom/oplusos/systemui/common/blurability/BlurConfig;Z)Z

    move-result p0

    if-eqz p0, :cond_15

    if-eqz p2, :cond_15

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    :cond_15
    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public final ensureBlurDrawable()V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-nez p0, :cond_5

    goto :goto_f

    :cond_5
    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getCachePlatformStaticBlurDrawable()Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    move-result-object v0

    if-nez v0, :cond_f

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    :cond_f
    :goto_f
    return-void
.end method

.method public final getBackgroundColor()I
    .registers 2

    iget-boolean v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->isImmersiveState:Z

    if-eqz v0, :cond_e

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->context:Landroid/content/Context;

    const v0, 0x7f06089a

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0

    :cond_e
    invoke-direct {p0}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->getMaterialColorManager()Lcom/oplus/systemui/notification/color/MaterialColorManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/notification/color/MaterialColorManager;->getCurrentCapsuleMaterialColor()I

    move-result v0

    if-eqz v0, :cond_21

    invoke-direct {p0}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->getMaterialColorManager()Lcom/oplus/systemui/notification/color/MaterialColorManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/color/MaterialColorManager;->getCurrentCapsuleMaterialColor()I

    move-result p0

    return p0

    :cond_21
    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->context:Landroid/content/Context;

    const v0, 0x7f060165

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0
.end method

.method public final getBlurDrawable()Lcom/oplus/posteffect/drawable/MetaBallBlurDrawable;
    .registers 3

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getCachePlatformStaticBlurDrawable()Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    move-result-object p0

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;->getBlurDrawable()Lcom/oplus/posteffect/BlurDrawable;

    move-result-object p0

    goto :goto_11

    :cond_10
    move-object p0, v0

    :goto_11
    instance-of v1, p0, Lcom/oplus/posteffect/drawable/MetaBallBlurDrawable;

    if-eqz v1, :cond_18

    check-cast p0, Lcom/oplus/posteffect/drawable/MetaBallBlurDrawable;

    return-object p0

    :cond_18
    return-object v0
.end method

.method public final getContext()Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final initBackground(Landroid/view/View;Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;)V
    .registers 3

    iput-object p2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->pathProvider:Lcom/oplus/systemui/notification/lockscreen/effect/AutoRoundRectPathProvider;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->requireBlurProxyForView(Landroid/view/View;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object p2

    iput-object p2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p2, :cond_d

    invoke-virtual {p2}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    :cond_d
    sget-object p0, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->INSTANCE:Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p0, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->isMiddleOrHighAnimLevel:Z

    if-eqz p0, :cond_1b

    const/4 p0, 0x2

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    :cond_1b
    return-void
.end method

.method public final initSharedBgManager(Lcom/oplus/systemui/notification/lockscreen/capsule/background/CapsuleShardBackgroundDrawableManager;)V
    .registers 2

    iput-object p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->sharedBgManager:Lcom/oplus/systemui/notification/lockscreen/capsule/background/CapsuleShardBackgroundDrawableManager;

    return-void
.end method

.method public final onClearTransient(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->onVisibilityAggregated(Z)V

    :cond_8
    const-string v0, "capsule remove"

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurManager:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-virtual {v2, p1, v1, v0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->releaseBlurProxyForView(Landroid/view/View;ZLjava/lang/String;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object p1

    sget-object v0, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->INSTANCE:Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;

    invoke-virtual {v0}, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->getDefaultRadius()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setCornerRadius(F)V

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getGradientStrokeCornerParam()Lcom/oplus/posteffect/params/CornerParams;

    move-result-object v0

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getCornerRadius()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/oplus/posteffect/params/CornerParams;->setRadius(F)V

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    :cond_1f
    return-void
.end method

.method public final requireBlurProxyForView(Landroid/view/View;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 8

    sget-object v2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->CAPSULE:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    const/4 v4, 0x0

    const/16 v5, 0x8

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurManager:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->requireBlurProxyForView$default(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;FLcom/oplus/systemui/notification/row/material/NotificationBlurMode;I)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v0

    sget-object v1, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->INSTANCE:Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;

    invoke-virtual {v1}, Lcom/oplus/systemui/notification/lockscreen/config/CapsuleConfig;->getDefaultRadius()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setCornerRadius(F)V

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setRadiusWeight(Ljava/lang/Float;)V

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v0

    sget-object v1, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->INSTANCE:Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getCornerRadius()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->createCapsuleCornerParams(F)Lcom/oplus/posteffect/params/CornerParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setGradientStrokeCornerParam(Lcom/oplus/posteffect/params/CornerParams;)V

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->context:Landroid/content/Context;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isMiddleOrHighAnimLevel(Landroid/content/Context;Z)Z

    move-result p0

    if-eqz p0, :cond_43

    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypePlatformStatic;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypePlatformStatic;

    goto :goto_45

    :cond_43
    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    :goto_45
    invoke-virtual {p1, p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;)V

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setSupportMetaBall(Z)V

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object p0

    new-instance v0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p1, v0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper$$ExternalSyntheticLambda0;->f$0:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {p0, v0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setOnBlurDrawableCreated(Lkotlin/jvm/functions/Function1;)V

    return-object p1
.end method

.method public final setImmersiveState(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->isImmersiveState:Z

    return-void
.end method

.method public final setScrimAlpha(F)V
    .registers 4

    sget-object v0, Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleScrimAlphaHelper;->INSTANCE:Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleScrimAlphaHelper;

    sget-object v1, Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleScrimAlphaHelper$ScrimAlphaType;->CAPSULE_ITEM_BACKGROUND:Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleScrimAlphaHelper$ScrimAlphaType;

    invoke-virtual {v0, v1, p1}, Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleScrimAlphaHelper;->computeScrimAlphaBase(Lcom/oplus/systemui/notification/lockscreen/capsule/utils/CapsuleScrimAlphaHelper$ScrimAlphaType;F)F

    move-result v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    if-eq p1, v0, :cond_26

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->getBlurDrawable()Lcom/oplus/posteffect/drawable/MetaBallBlurDrawable;

    move-result-object v0

    if-eqz v0, :cond_26

    iget p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->scrimColor:I

    invoke-static {p0, p1}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/oplus/posteffect/drawable/MetaBallBlurDrawable;->setMetaColor(I)V

    :cond_26
    return-void
.end method

.method public final setStrokeAndShadowAlpha(FFLjava/lang/Float;)V
    .registers 10

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p0, :cond_22

    sget-object v0, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getGradientStrokeLineParam()Lcom/oplus/posteffect/params/GradientStrokeLineParams;

    move-result-object v1

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getInnerShadowParams()Lcom/oplus/posteffect/params/InnerShadowParams;

    move-result-object v2

    move v3, p1

    move v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->applyAodProgressToCapsule(Lcom/oplus/posteffect/params/GradientStrokeLineParams;Lcom/oplus/posteffect/params/InnerShadowParams;FFLjava/lang/Float;)Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    :cond_22
    return-void
.end method

.method public final setStrokeRadius(FZ)V
    .registers 5

    const/4 v0, 0x0

    if-eqz p2, :cond_27

    iget-object p2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->smoothSharedViewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p2, :cond_c

    invoke-virtual {p2, v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_d

    :cond_c
    move-object p2, v0

    :goto_d
    instance-of v1, p2, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    if-eqz v1, :cond_14

    move-object v0, p2

    check-cast v0, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    :cond_14
    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;->getBlurDrawable()Lcom/oplus/posteffect/BlurDrawable;

    move-result-object p2

    if-eqz p2, :cond_4a

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->conicConerParam:Lcom/oplus/posteffect/params/CornerParams;

    invoke-virtual {v0, p1}, Lcom/oplus/posteffect/params/CornerParams;->setRadius(F)V

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->conicConerParam:Lcom/oplus/posteffect/params/CornerParams;

    invoke-virtual {p2, p0}, Lcom/oplus/posteffect/drawable/BaseDrawable;->setCornerParams(Lcom/oplus/posteffect/params/CornerParams;)Z

    return-void

    :cond_27
    iget-object p2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p2, :cond_30

    invoke-virtual {p2, v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    goto :goto_31

    :cond_30
    move-object p2, v0

    :goto_31
    instance-of v1, p2, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    if-eqz v1, :cond_38

    move-object v0, p2

    check-cast v0, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    :cond_38
    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;->getBlurDrawable()Lcom/oplus/posteffect/BlurDrawable;

    move-result-object p2

    if-eqz p2, :cond_4a

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->g2ConerParam:Lcom/oplus/posteffect/params/CornerParams;

    invoke-virtual {v0, p1}, Lcom/oplus/posteffect/params/CornerParams;->setRadius(F)V

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->g2ConerParam:Lcom/oplus/posteffect/params/CornerParams;

    invoke-virtual {p2, p0}, Lcom/oplus/posteffect/drawable/BaseDrawable;->setCornerParams(Lcom/oplus/posteffect/params/CornerParams;)Z

    :cond_4a
    return-void
.end method

.method public final setStrokeState(Z)V
    .registers 4

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    const/4 v1, 0x0

    if-eqz p1, :cond_11

    invoke-virtual {p0, v1, v1}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->enablePathProvider(ZZ)Z

    move-result p0

    if-eqz p0, :cond_1a

    goto :goto_17

    :cond_11
    invoke-virtual {p0, v1, v1}, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->enablePathProvider(ZZ)Z

    move-result p0

    if-eqz p0, :cond_1a

    :goto_17
    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    :cond_1a
    return-void
.end method

.method public final updateCornerWeight(Z)V
    .registers 5

    iget-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_b

    :cond_a
    move-object v0, v1

    :goto_b
    instance-of v2, v0, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    if-eqz v2, :cond_12

    move-object v1, v0

    check-cast v1, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;

    :cond_12
    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/platformblur/PlatformBlurDrawable;->getBlurDrawable()Lcom/oplus/posteffect/BlurDrawable;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->g2ConerParam:Lcom/oplus/posteffect/params/CornerParams;

    if-eqz p1, :cond_21

    const/high16 p1, 0x40000000    # 2.0f

    goto :goto_23

    :cond_21
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_23
    invoke-virtual {v1, p1}, Lcom/oplus/posteffect/params/CornerParams;->setWeight(F)V

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->g2ConerParam:Lcom/oplus/posteffect/params/CornerParams;

    invoke-virtual {v0, p0}, Lcom/oplus/posteffect/drawable/BaseDrawable;->setCornerParams(Lcom/oplus/posteffect/params/CornerParams;)Z

    :cond_2b
    return-void
.end method

.method public final useSmoothRadius(Ljava/lang/String;Z)V
    .registers 4

    iget-object p1, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->sharedBgManager:Lcom/oplus/systemui/notification/lockscreen/capsule/background/CapsuleShardBackgroundDrawableManager;

    const/4 v0, 0x0

    if-eqz p2, :cond_e

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/oplus/systemui/notification/lockscreen/capsule/background/CapsuleShardBackgroundDrawableManager;->requestSharedProxy()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object v0

    :cond_b
    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->smoothSharedViewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    return-void

    :cond_e
    if-eqz p1, :cond_15

    iget-object p2, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->smoothSharedViewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    invoke-virtual {p1, p2}, Lcom/oplus/systemui/notification/lockscreen/capsule/background/CapsuleShardBackgroundDrawableManager;->releaseSharedProxy(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;)V

    :cond_15
    iput-object v0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->smoothSharedViewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    return-void
.end method

.method public final verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    iget-object p0, p0, Lcom/oplus/systemui/notification/lockscreen/capsule/CapsuleBackgroundHelper;->viewBlurProxy:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    const/4 v0, 0x0

    if-eqz p0, :cond_d

    invoke-virtual {p0, p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_d

    return p1

    :cond_d
    return v0
.end method

