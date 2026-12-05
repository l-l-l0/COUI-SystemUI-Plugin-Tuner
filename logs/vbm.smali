.class public final Lcom/oplus/systemui/notification/blur/ViewBlurManager;
.super Ljava/lang/Object;
.source "go/retraceme 777fc5197934b5583aa5fdc1722c105944f842fb970c6a9ffafbccbc8d2eef9f"

# interfaces
.implements Lcom/android/systemui/statusbar/policy/ConfigurationController$ConfigurationListener;
.implements Lcom/android/systemui/Dumpable;


# static fields
.field public static final Companion:Lcom/oplus/systemui/notification/blur/ViewBlurManager$Companion;

.field private static final TAG:Ljava/lang/String; = "ViewBlurManager"


# instance fields
.field private final applicationScope:Lkotlinx/coroutines/CoroutineScope;

.field public blurCornerRadius:F

.field private final capsuleCardViews:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public cardBlurColor:I

.field private final collectionListener:Lcom/oplus/systemui/notification/blur/ViewBlurManager$collectionListener$1;

.field private final configurationController:Lcom/android/systemui/statusbar/policy/ConfigurationController;

.field private final context:Landroid/content/Context;

.field public final customCardMixedBottomLayerColor:I

.field public final customCardMixedTopLayerColor:I

.field private final customCardViews:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final decoratorsCardViews:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcom/android/systemui/statusbar/notification/collection/PipelineEntry;",
            ">;"
        }
    .end annotation
.end field

.field public fullScreenBannerRadius:F

.field private headsUpMixProgress:Ljava/lang/Float;

.field private final headsUpWindow:Ldagger/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldagger/Lazy;"
        }
    .end annotation
.end field

.field public volatile isNightMode:Z

.field private final keyguardStateControllerImpl:Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;

.field public lowGaussianNormalCardMixedBottomLayerColor:I

.field public lowGaussianNormalCardMixedTopLayerColor:I

.field private final materialColorManager:Lcom/oplus/systemui/notification/color/MaterialColorManager;

.field private final mediaCarouselControllerExImp:Lcom/oplus/media/MediaCarouselControllerExImp;

.field private final menuCardViews:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final notifTracker:Lcom/android/systemui/statusbar/notification/collection/listbuilder/OnBeforeRenderListListener;

.field private final notificationEffectRepository:Ldagger/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldagger/Lazy;"
        }
    .end annotation
.end field

.field private final notificationKeyguardHelper:Ldagger/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldagger/Lazy;"
        }
    .end annotation
.end field

.field private final notificationMaterialColorEx:Ldagger/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldagger/Lazy;"
        }
    .end annotation
.end field

.field private pinningBgView:Landroid/view/View;

.field private final platformBlurManager:Ldagger/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldagger/Lazy;"
        }
    .end annotation
.end field

.field private final statusBarStateController:Lcom/android/systemui/statusbar/SysuiStatusBarStateController;

.field private final viewBlurProxyes:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/view/View;",
            "Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;",
            ">;"
        }
    .end annotation
.end field

.field private wallpaperBitmap:Landroid/graphics/Bitmap;


# direct methods
.method public static $r8$lambda$mzaqBMzk4aZBtxqO2eoH6J_ViSY(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Lkotlin/Unit;
    .registers 3

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    if-eqz v1, :cond_a

    check-cast v0, Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;->getExt()Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundViewExt;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundViewExt;->notifyMaterialColorChanged()V

    goto :goto_a

    :cond_30
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static $r8$lambda$sxz4XgHpuKrsFqKL_PEaaCvDeB8(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/view/View;)Z
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpWindow:Ldagger/Lazy;

    invoke-interface {p0}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/notification/headsup/windowframe/HeadsUpContainerWindow;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/notification/headsup/windowframe/HeadsUpContainerWindow;->isHeadsUpView(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager$Companion;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->Companion:Lcom/oplus/systemui/notification/blur/ViewBlurManager$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;Lcom/android/systemui/statusbar/SysuiStatusBarStateController;Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;Lcom/oplus/media/MediaCarouselControllerExImp;Lcom/android/systemui/statusbar/policy/ConfigurationController;Ldagger/Lazy;Ldagger/Lazy;Lcom/oplus/systemui/notification/color/MaterialColorManager;Lkotlinx/coroutines/CoroutineScope;Ldagger/Lazy;Ldagger/Lazy;Ldagger/Lazy;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;",
            "Lcom/android/systemui/statusbar/SysuiStatusBarStateController;",
            "Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;",
            "Lcom/oplus/media/MediaCarouselControllerExImp;",
            "Lcom/android/systemui/statusbar/policy/ConfigurationController;",
            "Ldagger/Lazy;",
            "Ldagger/Lazy;",
            "Lcom/oplus/systemui/notification/color/MaterialColorManager;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Ldagger/Lazy;",
            "Ldagger/Lazy;",
            "Ldagger/Lazy;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->statusBarStateController:Lcom/android/systemui/statusbar/SysuiStatusBarStateController;

    iput-object p4, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->keyguardStateControllerImpl:Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;

    iput-object p5, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->mediaCarouselControllerExImp:Lcom/oplus/media/MediaCarouselControllerExImp;

    iput-object p6, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->configurationController:Lcom/android/systemui/statusbar/policy/ConfigurationController;

    iput-object p7, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->platformBlurManager:Ldagger/Lazy;

    iput-object p8, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpWindow:Ldagger/Lazy;

    iput-object p9, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->materialColorManager:Lcom/oplus/systemui/notification/color/MaterialColorManager;

    iput-object p10, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p11, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notificationEffectRepository:Ldagger/Lazy;

    iput-object p12, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notificationMaterialColorEx:Ldagger/Lazy;

    iput-object p13, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notificationKeyguardHelper:Ldagger/Lazy;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    const p3, 0x7f060cbe

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->cardBlurColor:I

    const p3, 0x7f060c8a

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->lowGaussianNormalCardMixedTopLayerColor:I

    const p3, 0x7f060c89

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->lowGaussianNormalCardMixedBottomLayerColor:I

    const p3, 0x7f0607d4

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    const p3, 0x7f0607d3

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    const p3, 0x7f060720

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardMixedTopLayerColor:I

    const p3, 0x7f06071f

    invoke-virtual {p1, p3}, Landroid/content/Context;->getColor(I)I

    move-result p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardMixedBottomLayerColor:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p5, 0x7f071545

    invoke-virtual {p3, p5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->blurCornerRadius:F

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const p5, 0x7f070c6b

    invoke-virtual {p3, p5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->fullScreenBannerRadius:F

    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardViews:Ljava/util/HashSet;

    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->decoratorsCardViews:Ljava/util/HashSet;

    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->menuCardViews:Ljava/util/HashSet;

    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->capsuleCardViews:Ljava/util/HashSet;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Configuration;->isNightModeActive()Z

    move-result p3

    iput-boolean p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isNightMode:Z

    new-instance p3, Lcom/oplus/systemui/notification/blur/ViewBlurManager$notifTracker$1;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-object p0, p3, Lcom/oplus/systemui/notification/blur/ViewBlurManager$notifTracker$1;->this$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object p3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notifTracker:Lcom/android/systemui/statusbar/notification/collection/listbuilder/OnBeforeRenderListListener;

    new-instance p5, Lcom/oplus/systemui/notification/blur/ViewBlurManager$collectionListener$1;

    invoke-direct {p5}, Ljava/lang/Object;-><init>()V

    iput-object p0, p5, Lcom/oplus/systemui/notification/blur/ViewBlurManager$collectionListener$1;->this$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object p5, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->collectionListener:Lcom/oplus/systemui/notification/blur/ViewBlurManager$collectionListener$1;

    new-instance p7, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda0;

    const/4 p8, 0x0

    invoke-direct {p7, p8}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p7, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {p9, p7}, Lcom/oplus/systemui/notification/color/MaterialColorManager;->setOnCurrentMaterialColorChanged(Lkotlin/jvm/functions/Function1;)V

    new-instance p7, Lcom/oplus/systemui/notification/blur/ViewBlurManager$2;

    invoke-direct {p7}, Ljava/lang/Object;-><init>()V

    iput-object p0, p7, Lcom/oplus/systemui/notification/blur/ViewBlurManager$2;->this$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {p4, p7}, Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;->addCallback(Lcom/android/systemui/statusbar/policy/KeyguardStateController$Callback;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p4

    new-instance p7, Lcom/oplus/systemui/notification/blur/ViewBlurManager$3;

    const/4 p9, 0x0

    invoke-direct {p7, p0, p9}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$3;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Lkotlin/coroutines/Continuation;)V

    const/4 p11, 0x2

    invoke-static {p10, p4, p9, p7, p11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    invoke-virtual {p2, p3}, Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;->addOnBeforeRenderListListener(Lcom/android/systemui/statusbar/notification/collection/listbuilder/OnBeforeRenderListListener;)V

    invoke-virtual {p2, p5}, Lcom/android/systemui/statusbar/notification/collection/NotifPipeline;->addCollectionListener(Lcom/android/systemui/statusbar/notification/collection/notifcollection/NotifCollectionListener;)V

    invoke-interface {p6, p0}, Lcom/android/systemui/statusbar/policy/CallbackController;->addCallback(Ljava/lang/Object;)V

    sget-object p2, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p2, p1}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->initOlive(Landroid/content/Context;)V

    invoke-static {p1, p8}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isMiddleOrHighAnimLevel(Landroid/content/Context;Z)Z

    move-result p1

    if-eqz p1, :cond_122

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    invoke-virtual {p1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$4$1;

    invoke-direct {p2, p0, p9}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$4$1;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {p10, p1, p9, p2, p11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    invoke-virtual {p1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$4$2;

    invoke-direct {p2, p0, p9}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$4$2;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {p10, p1, p9, p2, p11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p1

    new-instance p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$4$3;

    invoke-direct {p2, p0, p9}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$4$3;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Lkotlin/coroutines/Continuation;)V

    invoke-static {p10, p1, p9, p2, p11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    :cond_122
    return-void
.end method

.method public static final access$delaySetStaticBlur(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)V
    .registers 3

    sget-object v0, Lcom/oplus/systemui/statusbar/phone/ScrimControllerExImp;->Companion:Lcom/oplus/systemui/statusbar/phone/ScrimControllerExImp$Companion;

    iget-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/statusbar/phone/ScrimControllerExImp$Companion;->getNotifiAndQsBlurManager(Landroid/content/Context;)Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager;->getScreenBlurredBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1e

    new-instance v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$delaySetStaticBlur$1;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p0, v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$delaySetStaticBlur$1;->this$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    iput-object v0, v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$delaySetStaticBlur$1;->$staticBlurManager:Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager;->addBlurredBitmapObserver(Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager$BlurStepsObserver;)Z

    return-void

    :cond_1e
    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->updateRowsBlur()V

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getCustomCardViews$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ljava/util/HashSet;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardViews:Ljava/util/HashSet;

    return-object p0
.end method

.method public static final synthetic access$getDecoratorsCardViews$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ljava/util/HashSet;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->decoratorsCardViews:Ljava/util/HashSet;

    return-object p0
.end method

.method public static final synthetic access$getKeyguardStateControllerImpl$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->keyguardStateControllerImpl:Lcom/android/systemui/statusbar/policy/KeyguardStateControllerImpl;

    return-object p0
.end method

.method public static final synthetic access$getMaterialColorManager$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Lcom/oplus/systemui/notification/color/MaterialColorManager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->materialColorManager:Lcom/oplus/systemui/notification/color/MaterialColorManager;

    return-object p0
.end method

.method public static final synthetic access$getMenuCardViews$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ljava/util/HashSet;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->menuCardViews:Ljava/util/HashSet;

    return-object p0
.end method

.method public static final synthetic access$getNotificationEffectRepository$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ldagger/Lazy;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notificationEffectRepository:Ldagger/Lazy;

    return-object p0
.end method

.method public static final synthetic access$getNotificationMaterialColorEx$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ldagger/Lazy;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notificationMaterialColorEx:Ldagger/Lazy;

    return-object p0
.end method

.method public static final synthetic access$getPlatformBlurManager$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ldagger/Lazy;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->platformBlurManager:Ldagger/Lazy;

    return-object p0
.end method

.method public static final synthetic access$getStatusBarStateController$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Lcom/android/systemui/statusbar/SysuiStatusBarStateController;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->statusBarStateController:Lcom/android/systemui/statusbar/SysuiStatusBarStateController;

    return-object p0
.end method

.method public static final synthetic access$getViewBlurProxyes$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Ljava/util/HashMap;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    return-object p0
.end method

.method public static final synthetic access$getWallpaperBitmap$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Landroid/graphics/Bitmap;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->wallpaperBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public static final synthetic access$setEntries$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Ljava/util/List;)V
    .registers 2

    iput-object p1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->entries:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$setWallpaperBitmap$p(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/graphics/Bitmap;)V
    .registers 2

    iput-object p1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->wallpaperBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public static final access$updatePlatformBlurMode(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Z)V
    .registers 3

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->platformBlurManager:Ldagger/Lazy;

    invoke-interface {v0}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager;

    if-eqz p1, :cond_16

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isLowGaussianLevel(Landroid/content/Context;Z)Z

    move-result p0

    if-nez p0, :cond_16

    sget-object p0, Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager$PlatformBlurMode;->MOTION:Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager$PlatformBlurMode;

    goto :goto_18

    :cond_16
    sget-object p0, Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager$PlatformBlurMode;->AUTO:Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager$PlatformBlurMode;

    :goto_18
    invoke-virtual {v0, p0}, Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager;->setPlatformBlurMode(Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager$PlatformBlurMode;)V

    return-void
.end method

.method public static isOnKeyGuard$default(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Z
    .registers 3

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->statusBarStateController:Lcom/android/systemui/statusbar/SysuiStatusBarStateController;

    invoke-interface {p0}, Lcom/android/systemui/statusbar/SysuiStatusBarStateController;->getCurrentOrUpcomingState()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_f

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    return v0
.end method

.method public static logViewBlurInfo(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Ljava/lang/String;)V
    .registers 7

    sget-object v0, Lcom/oplusos/systemui/common/blurability/DebugTool;->INSTANCE:Lcom/oplusos/systemui/common/blurability/DebugTool;

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/DebugTool;->getLogBuffer()Lcom/android/systemui/log/LogBuffer;

    move-result-object v0

    if-eqz v0, :cond_3c

    sget-object v1, Lcom/android/systemui/log/core/LogLevel;->DEBUG:Lcom/android/systemui/log/core/LogLevel;

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurType()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;

    move-result-object v2

    invoke-virtual {p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getView()Landroid/view/View;

    move-result-object p0

    const/4 v3, 0x0

    invoke-static {p0, v3}, Lcom/oplusos/systemui/common/blurability/DebugToolKt;->getName(Landroid/view/View;Z)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "updateBlurType-from-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " for "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const-string v2, "ViewBlurManager"

    invoke-virtual {v0, v2, v1, p0, p1}, Lcom/android/systemui/log/LogBuffer;->log(Ljava/lang/String;Lcom/android/systemui/log/core/LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3c
    return-void
.end method

.method public static synthetic requireBlurProxyForView$default(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/view/View;I)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 4

    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_6

    const/4 p2, 0x0

    goto :goto_7

    :cond_6
    const/4 p2, 0x1

    .line 20
    :goto_7
    sget-object v0, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->INSTANCE:Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;

    invoke-virtual {v0}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->getDefaultWeight()F

    move-result v0

    .line 21
    invoke-virtual {p0, p1, p2, v0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->requireBlurProxyForView(Landroid/view/View;ZF)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic requireBlurProxyForView$default(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;FLcom/oplus/systemui/notification/row/material/NotificationBlurMode;I)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 7

    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_a

    sget-object p3, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->INSTANCE:Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;

    invoke-virtual {p3}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->getDefaultWeight()F

    move-result p3

    :cond_a
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_f

    const/4 p4, 0x0

    :cond_f
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->requireBlurProxyForView(Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;FLcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final actionForAllCards(Lkotlin/jvm/functions/Function2;)V
    .registers 7

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->entries:Ljava/util/List;

    if-eqz v0, :cond_7b

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/statusbar/notification/collection/PipelineEntry;

    instance-of v2, v1, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;

    if-eqz v2, :cond_32

    check-cast v1, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;->getRow()Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/statusbar/notification/row/ActivatableNotificationView;->mBackgroundNormal:Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    iget-object v3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;->getRow()Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/statusbar/notification/row/ActivatableNotificationView;->mBackgroundNormal:Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_32
    instance-of v2, v1, Lcom/android/systemui/statusbar/notification/collection/GroupEntry;

    if-eqz v2, :cond_a

    check-cast v1, Lcom/android/systemui/statusbar/notification/collection/GroupEntry;

    invoke-virtual {v1}, Lcom/android/systemui/statusbar/notification/collection/GroupEntry;->getSummary()Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;

    move-result-object v2

    if-eqz v2, :cond_4f

    invoke-virtual {v2}, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;->getRow()Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    move-result-object v2

    if-eqz v2, :cond_4f

    iget-object v2, v2, Lcom/android/systemui/statusbar/notification/row/ActivatableNotificationView;->mBackgroundNormal:Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    iget-object v3, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4f
    invoke-virtual {v1}, Lcom/android/systemui/statusbar/notification/collection/GroupEntry;->getChildren()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_59
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;

    invoke-virtual {v2}, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;->getRow()Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/statusbar/notification/row/ActivatableNotificationView;->mBackgroundNormal:Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    iget-object v4, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v2}, Lcom/android/systemui/statusbar/notification/collection/NotificationEntry;->getRow()Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/statusbar/notification/row/ActivatableNotificationView;->mBackgroundNormal:Lcom/android/systemui/statusbar/notification/row/NotificationBackgroundView;

    invoke-virtual {v4, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v3, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_59

    :cond_7b
    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardViews:Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_81
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_97

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_81

    :cond_97
    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->decoratorsCardViews:Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9d

    :cond_b3
    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->menuCardViews:Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_cf

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b9

    :cond_cf
    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->capsuleCardViews:Ljava/util/HashSet;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_eb

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d5

    :cond_eb
    return-void
.end method

.method public final blurForHeadsUp(Landroid/view/View;Z)V
    .registers 9

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isHighGaussianLevel(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isMiddleGaussianLevel(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    const-string v1, "[blurForHeadsUp] blurHeadsUpEnabled="

    invoke-static {v1, v0}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    const-string v4, "Common"

    const-string v5, "ViewBlurManager"

    invoke-static {v4, v5, v1, v2, v3}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v1, :cond_4b

    if-eqz p2, :cond_32

    iput-object p1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->pinningBgView:Landroid/view/View;

    :cond_32
    sget-object p0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->Companion:Lcom/android/systemui/statusbar/phone/ScrimControllerEx$Companion;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->isThirdTheme:Z

    if-nez p0, :cond_41

    if-nez v0, :cond_3e

    goto :goto_41

    :cond_3e
    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeMotion;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeMotion;

    goto :goto_43

    :cond_41
    :goto_41
    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    :goto_43
    invoke-virtual {v1, p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;)V

    const-string p0, "[blurForHeadsUp]"

    invoke-static {v1, p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->logViewBlurInfo(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Ljava/lang/String;)V

    :cond_4b
    return-void
.end method

.method public final cancelBlurForHeadsUp(Landroid/view/View;Z)V
    .registers 5

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v0, :cond_19

    const/4 v1, 0x0

    if-eqz p2, :cond_f

    iput-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->pinningBgView:Landroid/view/View;

    :cond_f
    iput-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpMixProgress:Ljava/lang/Float;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->refreshBlurType(Landroid/view/View;)V

    const-string p0, "[cancelBlurHeadsUp]"

    invoke-static {v0, p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->logViewBlurInfo(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Ljava/lang/String;)V

    :cond_19
    return-void
.end method

.method public final clearHeadsUpMixProgress()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpMixProgress:Ljava/lang/Float;

    return-void
.end method

.method public final customCardPlatformMixConfig()Lcom/oplusos/systemui/common/blurability/BlurMixConfig;
    .registers 4

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->globalBlurMode()Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    move-result-object v0

    sget-object v1, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->useMotionBlur()Z

    move-result p0

    const-string v2, "init"

    invoke-virtual {v1, v0, p0, v2}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->normalCardPlatformMixConfig(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;ZLjava/lang/String;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixMultiWithShader;

    move-result-object p0

    return-object p0
.end method

.method public final decideBlurType()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;
    .registers 3

    sget-object v0, Lcom/oplus/systemui/qs/observer/SuperPowerSaveSettingsObserver;->Companion:Lcom/oplus/systemui/qs/observer/SuperPowerSaveSettingsObserver$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/observer/SuperPowerSaveSettingsObserver$Companion;->getInstance()Lcom/oplus/systemui/qs/observer/SuperPowerSaveSettingsObserver;

    move-result-object v0

    iget-boolean v0, v0, Lcom/oplus/systemui/qs/observer/SuperPowerSaveSettingsObserver;->isSuperPowerSaveState:Z

    if-nez v0, :cond_3c

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isBAnimLevel(Z)Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isSinkFeatureNonShadeState()Z

    move-result p0

    if-eqz p0, :cond_1d

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isBPAnimLevel(Z)Z

    move-result p0

    if-nez p0, :cond_3c

    :cond_1d
    sget-object p0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->Companion:Lcom/android/systemui/statusbar/phone/ScrimControllerEx$Companion;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->isThirdTheme:Z

    if-eqz p0, :cond_27

    goto :goto_3c

    :cond_27
    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isBPAnimLevel(Z)Z

    move-result p0

    if-eqz p0, :cond_30

    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeBlendWallpaper;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeBlendWallpaper;

    return-object p0

    :cond_30
    invoke-static {}, Lcom/oplus/systemui/blur/GaussBlurUtils;->isGaussBlurDisabled()Z

    move-result p0

    if-eqz p0, :cond_39

    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    return-object p0

    :cond_39
    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypePlatformStatic;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypePlatformStatic;

    return-object p0

    :cond_3c
    :goto_3c
    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    return-object p0
.end method

.method public dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 9

    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    const-string v0, "ViewBlurManager:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    goto :goto_15

    :cond_35
    iget v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->cardBlurColor:I

    iget v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->blurCornerRadius:F

    iget-object v2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpMixProgress:Ljava/lang/Float;

    const-string v3, ", blurCornerRadius="

    const-string v4, ", headsUpMixProgress="

    const-string v5, "cardBlurColor="

    invoke-static {v1, v0, v5, v3, v4}, Lcom/android/systemui/biometrics/udfps/NormalizedTouchData$$ExternalSyntheticOutline0;->m(FILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->entries:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "entries="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardViews:Ljava/util/HashSet;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "customCardViews="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->materialColorManager:Lcom/oplus/systemui/notification/color/MaterialColorManager;

    invoke-virtual {p0, p1, p2}, Lcom/oplus/systemui/notification/color/MaterialColorManager;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final getBlurProxyForView(Landroid/view/View;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    return-object p0
.end method

.method public final getMixConfig(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig;
    .registers 7

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isBPAnimLevel(Z)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_26

    iget-boolean p1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isNightMode:Z

    iget p2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->lowGaussianNormalCardMixedTopLayerColor:I

    iget p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->lowGaussianNormalCardMixedBottomLayerColor:I

    if-eqz p1, :cond_1b

    new-instance p1, Lcom/oplusos/systemui/common/blurability/MixColor;

    const/4 v0, 0x4

    invoke-direct {p1, v0, p2, p0}, Lcom/oplusos/systemui/common/blurability/MixColor;-><init>(III)V

    invoke-static {p1}, Lcom/oplusos/systemui/common/util/NotifiAndQsPlatformBlurExKt;->panelElementPlatformMixConfig(Lcom/oplusos/systemui/common/blurability/MixColor;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object p0

    return-object p0

    :cond_1b
    new-instance p1, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    new-instance v0, Lcom/oplusos/systemui/common/blurability/MixColor;

    invoke-direct {v0, v1, p2, p0}, Lcom/oplusos/systemui/common/blurability/MixColor;-><init>(III)V

    invoke-direct {p1, v0}, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;-><init>(Lcom/oplusos/systemui/common/blurability/MixColor;)V

    return-object p1

    :cond_26
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_c2

    const/4 v2, 0x5

    const/4 v3, 0x3

    if-eq p1, v1, :cond_a1

    if-eq p1, v3, :cond_9a

    if-eq p1, v2, :cond_8d

    const/4 v1, 0x6

    if-eq p1, v1, :cond_58

    const/16 v0, 0x8

    if-eq p1, v0, :cond_a1

    const/16 v0, 0x9

    const-string v1, "init"

    if-eq p1, v0, :cond_4d

    sget-object p1, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->useMotionBlur()Z

    move-result p0

    invoke-virtual {p1, p2, p0, v1}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->normalCardPlatformMixConfig(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;ZLjava/lang/String;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixMultiWithShader;

    move-result-object p0

    return-object p0

    :cond_4d
    sget-object p1, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->useMotionBlur()Z

    move-result p0

    invoke-virtual {p1, p2, v1, p0}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->expandGroupHeaderBtnPlatformMixConfig(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;Ljava/lang/String;Z)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixMultiWithShader;

    move-result-object p0

    return-object p0

    :cond_58
    iget-boolean p1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isNightMode:Z

    if-eqz p1, :cond_6b

    sget-object p1, Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository;->Companion:Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository$Companion;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p1, Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository;->isSupportBlurStroke:Z

    if-eqz p1, :cond_68

    sget-object p1, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsDark;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsDark;

    goto :goto_79

    :cond_68
    sget-object p1, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsDarkNoStroke;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsDarkNoStroke;

    goto :goto_79

    :cond_6b
    sget-object p1, Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository;->Companion:Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository$Companion;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p1, Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository;->isSupportBlurStroke:Z

    if-eqz p1, :cond_77

    sget-object p1, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsLight;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsLight;

    goto :goto_79

    :cond_77
    sget-object p1, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsLightNoStroke;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$DecoratorsCardMixedColorsLightNoStroke;

    :goto_79
    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    new-instance p2, Lcom/oplusos/systemui/common/blurability/MixColorWithShader;

    invoke-virtual {p1}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$NormalCardMixedColors;->getTopLayerColor()I

    move-result v1

    invoke-virtual {p1}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$NormalCardMixedColors;->getBottomLayerColor()I

    move-result p1

    invoke-direct {p2, v2, v1, v3, p1}, Lcom/oplusos/systemui/common/blurability/MixColorWithShader;-><init>(IIII)V

    invoke-static {p0, p2, v0}, Lcom/oplusos/systemui/common/util/NotifiAndQsPlatformBlurExKt;->panelElementPlatformMixWithShaderConfig(Landroid/content/Context;Lcom/oplusos/systemui/common/blurability/MixColorWithShader;Z)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixMultiWithShader;

    move-result-object p0

    return-object p0

    :cond_8d
    iget-boolean p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isNightMode:Z

    invoke-static {}, Lcom/oplus/systemui/qs/base/res/util/StrokeCornerUtils;->isSupportStroke()Z

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p1, p2}, Lcom/oplusos/systemui/common/util/QSBlurConfigProvider;->getInactiveBlurConfig(ZZF)Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object p0

    return-object p0

    :cond_9a
    sget-object p0, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p0, p2}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->closeAllPlatformMixConfig(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingleWithShader;

    move-result-object p0

    return-object p0

    :cond_a1
    sget-object p0, Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository;->Companion:Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository$Companion;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean p0, Lcom/oplus/systemui/notification/lockscreen/effect/NotificationEffectRepository;->isSupportBlurStroke:Z

    if-eqz p0, :cond_ad

    sget-object p0, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$CapsuleCardMixedColors;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$CapsuleCardMixedColors;

    goto :goto_af

    :cond_ad
    sget-object p0, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$CapsuleCardMixedColorsNoStroke;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$CapsuleCardMixedColorsNoStroke;

    :goto_af
    new-instance p1, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingleWithShader;

    new-instance p2, Lcom/oplusos/systemui/common/blurability/MixColorWithShader;

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$NormalCardMixedColors;->getTopLayerColor()I

    move-result v0

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$NormalCardMixedColors;->getBottomLayerColor()I

    move-result p0

    invoke-direct {p2, v2, v0, v3, p0}, Lcom/oplusos/systemui/common/blurability/MixColorWithShader;-><init>(IIII)V

    invoke-direct {p1, p2}, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingleWithShader;-><init>(Lcom/oplusos/systemui/common/blurability/MixColorWithShader;)V

    return-object p1

    :cond_c2
    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardPlatformMixConfig()Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object p0

    return-object p0
.end method

.method public final globalBlurMode()Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->notificationMaterialColorEx:Ldagger/Lazy;

    invoke-interface {p0}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/notification/row/material/NotificationMaterialColorEx;

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/row/material/NotificationMaterialColorEx;->getBlurMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    return-object p0
.end method

.method public final headsupCardMotionMixConfig(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;
    .registers 6

    sget-object v0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->Companion:Lcom/android/systemui/statusbar/phone/ScrimControllerEx$Companion;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->isThirdTheme:Z

    const/4 v1, 0x0

    if-nez v0, :cond_4e

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_26

    const/4 v0, 0x1

    const/4 v2, 0x4

    if-eq p1, v0, :cond_17

    if-eq p1, v2, :cond_26

    return-object v1

    :cond_17
    new-instance p1, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    new-instance p2, Lcom/oplusos/systemui/common/blurability/MixColor;

    iget v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardMixedTopLayerColor:I

    iget p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardMixedBottomLayerColor:I

    invoke-direct {p2, v2, v0, p0}, Lcom/oplusos/systemui/common/blurability/MixColor;-><init>(III)V

    invoke-direct {p1, p2}, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;-><init>(Lcom/oplusos/systemui/common/blurability/MixColor;)V

    return-object p1

    :cond_26
    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpMixProgress:Ljava/lang/Float;

    new-instance p1, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    if-eqz p0, :cond_37

    sget-object p2, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-virtual {p2, p0}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpMotionMixColor(F)Lcom/oplusos/systemui/common/blurability/MixColor;

    move-result-object p0

    goto :goto_4a

    :cond_37
    new-instance p0, Lcom/oplusos/systemui/common/blurability/MixColor;

    sget-object v0, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;

    invoke-virtual {v0, p2}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpMotionMixMode(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)I

    move-result v1

    invoke-virtual {v0, p2}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpTopLayerColor(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)I

    move-result v2

    invoke-virtual {v0, p2}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpBottomLayerColor(Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)I

    move-result p2

    invoke-direct {p0, v1, v2, p2}, Lcom/oplusos/systemui/common/blurability/MixColor;-><init>(III)V

    :goto_4a
    invoke-direct {p1, p0}, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;-><init>(Lcom/oplusos/systemui/common/blurability/MixColor;)V

    return-object p1

    :cond_4e
    return-object v1
.end method

.method public final isKeyguardMaterialColorState()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->statusBarStateController:Lcom/android/systemui/statusbar/SysuiStatusBarStateController;

    invoke-interface {p0}, Lcom/android/systemui/plugins/statusbar/StatusBarStateController;->getState()I

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public final isSinkFeatureNonShadeState()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->statusBarStateController:Lcom/android/systemui/statusbar/SysuiStatusBarStateController;

    invoke-interface {p0}, Lcom/android/systemui/plugins/statusbar/StatusBarStateController;->getState()I

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public final onDensityOrFontScaleChanged()V
    .registers 6

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->updateResource()V

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$updateCardPlatformMixConfig$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$updateCardPlatformMixConfig$1;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    invoke-static {v0, v1, v3, v2, v4}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    sget-object v0, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->initCache(Landroid/content/Context;)V

    return-void
.end method

.method public final onUiModeChanged()V
    .registers 6

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->isNightModeActive()Z

    move-result v0

    iput-boolean v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isNightMode:Z

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->updateResource()V

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$updateCardPlatformMixConfig$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$updateCardPlatformMixConfig$1;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    invoke-static {v0, v1, v3, v2, v4}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->materialColorManager:Lcom/oplus/systemui/notification/color/MaterialColorManager;

    const/4 v0, 0x1

    invoke-virtual {p0, v0, v0}, Lcom/oplus/systemui/notification/color/MaterialColorManager;->updateLowGaussianRowColor(ZZ)V

    return-void
.end method

.method public final refreshBlurType(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p1, :cond_12

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->refreshCardBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;)V

    const-string p0, "[refreshBlurType]"

    invoke-static {p1, p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->logViewBlurInfo(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Ljava/lang/String;)V

    :cond_12
    return-void
.end method

.method public final refreshCardBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;)V
    .registers 6

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpWindow:Ldagger/Lazy;

    invoke-interface {v0}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/notification/headsup/windowframe/HeadsUpContainerWindow;

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/notification/headsup/windowframe/HeadsUpContainerWindow;->isHeadsUpView(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result p0

    if-eqz p0, :cond_4b

    const-string p0, "Common"

    invoke-static {p0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4b

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "[refreshCardBlurType] viewBlurProxy:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ",isHeadsView"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ViewBlurManager-->"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "SystemUi--Common"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3f
    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->pinningBgView:Landroid/view/View;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    :cond_4b
    return-void

    :cond_4c
    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->pinningBgView:Landroid/view/View;

    const/4 v2, 0x0

    if-eqz v1, :cond_5a

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_5b

    :cond_5a
    move-object v1, v2

    :goto_5b
    instance-of v3, v1, Landroid/view/View;

    if-eqz v3, :cond_62

    check-cast v1, Landroid/view/View;

    goto :goto_63

    :cond_62
    move-object v1, v2

    :goto_63
    if-eqz v0, :cond_69

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    :cond_69
    :goto_69
    if-eqz v2, :cond_77

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    return-void

    :cond_72
    invoke-interface {v2}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    goto :goto_69

    :cond_77
    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->decideBlurType()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;)V

    return-void
.end method

.method public final refreshHeadsUpMotionMixByProgress(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;F)V
    .registers 10

    sget-object v0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->Companion:Lcom/android/systemui/statusbar/phone/ScrimControllerEx$Companion;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v0, Lcom/android/systemui/statusbar/phone/ScrimControllerEx;->isThirdTheme:Z

    if-eqz v0, :cond_b

    goto/16 :goto_84

    :cond_b
    invoke-static {}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getCardType()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt___CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-nez v0, :cond_20

    goto :goto_84

    :cond_20
    sget-object v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->NOTIFICATION:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-eq v0, v1, :cond_29

    sget-object v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->FULLSCREENBANNER:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-eq v0, v1, :cond_29

    goto :goto_84

    :cond_29
    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p2, v0, v1}, Lkotlin/ranges/RangesKt___RangesKt;->coerceIn(FFF)F

    move-result p2

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getMotionBlurMixConfig()Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    move-result-object v2

    sget-object v3, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpMotionMixModeByProgress(F)I

    move-result v3

    invoke-static {p2}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpMotionMixTopLayerByProgress(F)I

    move-result v4

    invoke-static {p2}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->resolveHeadsUpMotionMixBottomLayerByProgress(F)I

    move-result v5

    cmpg-float v0, p2, v0

    if-nez v0, :cond_4e

    goto :goto_52

    :cond_4e
    cmpg-float v0, p2, v1

    if-nez v0, :cond_54

    :goto_52
    const/4 v0, 0x1

    goto :goto_55

    :cond_54
    const/4 v0, 0x0

    :goto_55
    const/4 v1, 0x0

    if-eqz v0, :cond_5a

    move-object v6, v1

    goto :goto_5e

    :cond_5a
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    :goto_5e
    iput-object v6, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsUpMixProgress:Ljava/lang/Float;

    xor-int/lit8 p0, v0, 0x1

    if-eqz v2, :cond_68

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;->getMixColor()Lcom/oplusos/systemui/common/blurability/MixColor;

    move-result-object v1

    :cond_68
    if-eqz v1, :cond_85

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/MixColor;->getMode()I

    move-result v2

    if-ne v2, v3, :cond_85

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/MixColor;->getTopLayerColor()I

    move-result v2

    invoke-static {v2, v4, p0}, Lcom/oplus/systemui/notification/utlils/NotificationColorUtil;->isColorChangedUnderThreshold(III)Z

    move-result v2

    if-eqz v2, :cond_85

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/MixColor;->getBottomLayerColor()I

    move-result v1

    invoke-static {v1, v5, p0}, Lcom/oplus/systemui/notification/utlils/NotificationColorUtil;->isColorChangedUnderThreshold(III)Z

    move-result p0

    if-eqz p0, :cond_85

    :goto_84
    return-void

    :cond_85
    new-instance p0, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    new-instance v1, Lcom/oplusos/systemui/common/blurability/MixColor;

    invoke-direct {v1, v3, v4, v5}, Lcom/oplusos/systemui/common/blurability/MixColor;-><init>(III)V

    invoke-direct {p0, v1}, Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;-><init>(Lcom/oplusos/systemui/common/blurability/MixColor;)V

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setMotionBlurMixConfig(Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;)V

    if-eqz v0, :cond_c7

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_c7

    const-string v0, "Common"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[refreshHeadsUpMotionMixByProgress] progress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ", motionBlurMixConfig="

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "ViewBlurManager-->"

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "SystemUi--Common"

    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_c7
    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    return-void
.end method

.method public final refreshMotionMixConfig(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)V
    .registers 6

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getMotionBlurMixConfig()Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    move-result-object v0

    invoke-static {}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v1

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getCardType()I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-nez p2, :cond_25

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getView()Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p2, v2}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->resolveBlurMode(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Landroid/view/View;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    move-result-object p2

    :cond_25
    invoke-virtual {p0, v1, p2}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsupCardMotionMixConfig(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    move-result-object p0

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object p2

    invoke-virtual {p2, p0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setMotionBlurMixConfig(Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;)V

    invoke-static {v0, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_75

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result p2

    if-eqz p2, :cond_72

    const-string p2, "Common"

    invoke-static {p2}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_72

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "[refreshMotionMixConfig] viewBlurProxy:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",motionBlurMixConfig=("

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " -> "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "ViewBlurManager-->"

    invoke-virtual {p2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "SystemUi--Common"

    invoke-static {p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_72
    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->applyBlurConfig()V

    :cond_75
    return-void
.end method

.method public final releaseBlurProxyForView(Landroid/view/View;ZLjava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurType()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;

    move-result-object v1

    sget-object v2, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypePlatformStatic;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypePlatformStatic;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurType()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;

    move-result-object v1

    sget-object v2, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeBlendWallpaper;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeBlendWallpaper;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    if-eqz p2, :cond_29

    sget-object p2, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    invoke-virtual {v0, p2}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;)V

    :cond_29
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "[unBindBlurController] reason: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->logViewBlurInfo(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Ljava/lang/String;)V

    :cond_3a
    iget-object p2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardViews:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->decoratorsCardViews:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->menuCardViews:Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->capsuleCardViews:Ljava/util/HashSet;

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final requireBlurProxyForView(Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 5

    .line 326
    sget-object v0, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->INSTANCE:Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;

    invoke-virtual {v0}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->getDefaultWeight()F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->requireBlurProxyForView(Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;FLcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object p0

    return-object p0
.end method

.method public final requireBlurProxyForView(Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;FLcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v7, p2

    move-object/from16 v1, p4

    iget-object v3, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-nez v3, :cond_145

    sget-object v3, Lcom/oplusos/systemui/common/blurability/DebugTool;->INSTANCE:Lcom/oplusos/systemui/common/blurability/DebugTool;

    invoke-virtual {v3}, Lcom/oplusos/systemui/common/blurability/DebugTool;->getLogBuffer()Lcom/android/systemui/log/LogBuffer;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_3d

    sget-object v6, Lcom/android/systemui/log/core/LogLevel;->DEBUG:Lcom/android/systemui/log/core/LogLevel;

    invoke-static {v2, v5}, Lcom/oplusos/systemui/common/blurability/DebugToolKt;->getName(Landroid/view/View;Z)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "[requireBlurProxyForView] for "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " cardType "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "ViewBlurManager"

    invoke-virtual {v3, v9, v6, v8, v4}, Lcom/android/systemui/log/LogBuffer;->log(Ljava/lang/String;Lcom/android/systemui/log/core/LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3d
    invoke-virtual {v0, v7, v2, v1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->resolveBlurMode(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Landroid/view/View;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    move-result-object v3

    sget-object v6, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/oplusos/systemui/common/util/QSBlurConfigProvider;->getDefaultBlurRadius()I

    move-result v9

    iget v10, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->cardBlurColor:I

    invoke-virtual {v0, v7, v3}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->getMixConfig(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object v16

    invoke-virtual {v0, v7, v1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->headsupCardMotionMixConfig(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;

    move-result-object v17

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_60

    const/4 v6, 0x4

    if-eq v1, v6, :cond_60

    move/from16 v18, v5

    goto :goto_70

    :cond_60
    sget-object v1, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$HeadsUpCardBlurParams;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$HeadsUpCardBlurParams;

    invoke-virtual {v1}, Lcom/oplus/systemui/notification/blur/NotificationBlurMixColorParams$HeadsUpCardBlurParams;->getHeadsUpBlurRadius()Lcom/oplusos/systemui/common/olivelink/Scalar;

    move-result-object v1

    invoke-interface {v1}, Lcom/oplusos/systemui/common/olivelink/Scalar;->get()Ljava/lang/Number;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move/from16 v18, v1

    :goto_70
    sget-object v1, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {v1, v7, v3}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->getGradientStrokeLineParams(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/posteffect/params/GradientStrokeLineParams;

    move-result-object v12

    invoke-virtual {v1, v7, v3}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->getInnerShadowParams(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/posteffect/params/InnerShadowParams;

    move-result-object v14

    new-instance v8, Lcom/oplusos/systemui/common/blurability/BlurConfig;

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    const/16 v19, 0x0

    const v20, 0x1e6fabc

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v20}, Lcom/oplusos/systemui/common/blurability/BlurConfig;-><init>(IILjava/lang/Float;Lcom/oplus/posteffect/params/GradientStrokeLineParams;Lcom/oplus/posteffect/params/CornerParams;Lcom/oplus/posteffect/params/InnerShadowParams;ZLcom/oplusos/systemui/common/blurability/BlurMixConfig;Lcom/oplusos/systemui/common/blurability/BlurMixConfig$BlurMixSingle;ILcom/oplusos/systemui/common/blurability/WindowBlurConfig;I)V

    sget-object v6, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->FULLSCREENBANNER:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-ne v7, v6, :cond_91

    iget v9, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->fullScreenBannerRadius:F

    goto :goto_93

    :cond_91
    iget v9, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->blurCornerRadius:F

    :goto_93
    invoke-virtual {v8, v9}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setCornerRadius(F)V

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    invoke-virtual {v8, v9}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setCardType(I)V

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    const/4 v10, 0x7

    const/4 v11, 0x1

    if-eqz v9, :cond_aa

    if-eq v9, v11, :cond_aa

    if-eq v9, v10, :cond_aa

    goto :goto_ab

    :cond_aa
    move v5, v11

    :goto_ab
    invoke-virtual {v8, v5}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setSupportMetaBall(Z)V

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    if-eqz v5, :cond_b9

    if-eq v5, v11, :cond_b9

    if-eq v5, v10, :cond_b9

    goto :goto_c6

    :cond_b9
    sget-object v5, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->INSTANCE:Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;

    invoke-virtual {v8}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getCornerRadius()F

    move-result v9

    invoke-virtual {v5, v9, v11}, Lcom/oplus/systemui/notification/base/radius/SmoothRoundEx;->createCornerParams(FZ)Lcom/oplus/posteffect/params/CornerParams;

    move-result-object v5

    invoke-virtual {v8, v5}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setGradientStrokeCornerParam(Lcom/oplus/posteffect/params/CornerParams;)V

    :goto_c6
    invoke-virtual {v0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->useMotionBlur()Z

    move-result v5

    invoke-virtual {v8}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getPlatformMixConfig()Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object v9

    invoke-virtual {v1, v7, v3, v9, v5}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->updateMirrorScale(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;Lcom/oplusos/systemui/common/blurability/BlurMixConfig;Z)V

    sget-object v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->NOTIFICATION:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-eq v7, v1, :cond_d7

    :goto_d5
    move-object v6, v4

    goto :goto_103

    :cond_d7
    sget-object v12, Lcom/oplus/systemui/notification/blur/KeyguardStackingBlurConfig;->Companion:Lcom/oplus/systemui/notification/blur/KeyguardStackingBlurConfig$Companion;

    iget v13, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->cardBlurColor:I

    if-ne v7, v6, :cond_e1

    iget v1, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->fullScreenBannerRadius:F

    :goto_df
    move v14, v1

    goto :goto_e4

    :cond_e1
    iget v1, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->blurCornerRadius:F

    goto :goto_df

    :goto_e4
    invoke-virtual {v8}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getBlurRadius()I

    move-result v16

    invoke-virtual {v8}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getGradientStrokeCornerParam()Lcom/oplus/posteffect/params/CornerParams;

    move-result-object v1

    invoke-static {v1}, Lcom/oplus/posteffect/params/CornerParams;->copy$default(Lcom/oplus/posteffect/params/CornerParams;)Lcom/oplus/posteffect/params/CornerParams;

    move-result-object v17

    new-instance v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda4;->f$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    move/from16 v15, p3

    move-object/from16 v18, v1

    invoke-virtual/range {v12 .. v18}, Lcom/oplus/systemui/notification/blur/KeyguardStackingBlurConfig$Companion;->createKeyguardStackingBlurConfig(IFFILcom/oplus/posteffect/params/CornerParams;Lkotlin/jvm/functions/Function0;)Lcom/oplusos/systemui/common/blurability/platformblur/BlurConfigsProvider;

    move-result-object v4

    goto :goto_d5

    :goto_103
    new-instance v1, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    sget-object v3, Lcom/oplus/systemui/statusbar/phone/ScrimControllerExImp;->Companion:Lcom/oplus/systemui/statusbar/phone/ScrimControllerExImp$Companion;

    iget-object v4, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lcom/oplus/systemui/statusbar/phone/ScrimControllerExImp$Companion;->getNotifiAndQsBlurManager(Landroid/content/Context;)Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager;

    move-result-object v4

    new-instance v5, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda0;

    invoke-direct {v5, v11}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object v0, v5, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    move-object v3, v8

    invoke-direct/range {v1 .. v6}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;-><init>(Landroid/view/View;Lcom/oplusos/systemui/common/blurability/BlurConfig;Lcom/oplusos/systemui/common/blurability/screenshot/StaticBlurManager;Lkotlin/jvm/functions/Function1;Lcom/oplusos/systemui/common/blurability/platformblur/BlurConfigsProvider;)V

    iget-object v3, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    packed-switch v3, :pswitch_data_146

    :pswitch_127
    goto :goto_13f

    :pswitch_128
    iget-object v3, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->menuCardViews:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_13f

    :pswitch_12e
    iget-object v3, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->decoratorsCardViews:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_13f

    :pswitch_134
    iget-object v3, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->capsuleCardViews:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_13f

    :pswitch_13a
    iget-object v3, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->customCardViews:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_13f
    iget-object v0, v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->wallpaperBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setCurrentWallpaperBlurBitmap(Landroid/graphics/Bitmap;)V

    return-object v1

    :cond_145
    return-object v3

    :pswitch_data_146
    .packed-switch 0x1
        :pswitch_13a
        :pswitch_134
        :pswitch_12e
        :pswitch_127
        :pswitch_12e
        :pswitch_12e
        :pswitch_128
        :pswitch_134
        :pswitch_12e
    .end packed-switch
.end method

.method public final requireBlurProxyForView(Landroid/view/View;ZF)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;
    .registers 10
    .annotation runtime Lkotlin/Deprecated;
    .end annotation

    if-eqz p2, :cond_6

    .line 327
    sget-object p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->CUSTOM:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    :goto_4
    move-object v2, p2

    goto :goto_9

    :cond_6
    sget-object p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->NOTIFICATION:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    goto :goto_4

    :goto_9
    const/4 v4, 0x0

    const/16 v5, 0x8

    move-object v0, p0

    move-object v1, p1

    move v3, p3

    invoke-static/range {v0 .. v5}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->requireBlurProxyForView$default(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/view/View;Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;FLcom/oplus/systemui/notification/row/material/NotificationBlurMode;I)Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object p0

    return-object p0
.end method

.method public final resetCornerRadiusForView(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->viewBlurProxyes:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    if-eqz p1, :cond_15

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object p1

    if-eqz p1, :cond_15

    iget p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->blurCornerRadius:F

    invoke-virtual {p1, p0}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setCornerRadius(F)V

    :cond_15
    return-void
.end method

.method public final resolveBlurMode(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Landroid/view/View;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;
    .registers 5

    sget-object v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->NOTIFICATION:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-ne p1, v0, :cond_33

    if-eqz p3, :cond_b

    sget-object p1, Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;->UNINITIATED:Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    if-eq p3, p1, :cond_b

    return-object p3

    :cond_b
    if-eqz p2, :cond_33

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    :goto_11
    if-eqz p1, :cond_1f

    instance-of p2, p1, Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    if-eqz p2, :cond_1a

    check-cast p1, Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;

    goto :goto_20

    :cond_1a
    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    goto :goto_11

    :cond_1f
    const/4 p1, 0x0

    :goto_20
    if-eqz p1, :cond_33

    iget-object p1, p1, Lcom/android/systemui/statusbar/notification/row/ExpandableNotificationRow;->mRowEx:Lcom/android/systemui/statusbar/notification/row/OplusExpandableNotificationRowEx;

    invoke-interface {p1}, Lcom/android/systemui/statusbar/notification/row/OplusExpandableNotificationRowEx;->getNotificationBlurMode()Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    move-result-object p1

    sget-object p2, Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;->UNINITIATED:Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    if-eq p1, p2, :cond_33

    invoke-virtual {p1}, Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;->getNoBlur()Z

    move-result p2

    if-nez p2, :cond_33

    return-object p1

    :cond_33
    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->globalBlurMode()Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    move-result-object p0

    return-object p0
.end method

.method public final setWallpaperBlurBitmap(Landroid/graphics/Bitmap;)V
    .registers 6

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->materialColorManager:Lcom/oplus/systemui/notification/color/MaterialColorManager;

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/notification/color/MaterialColorManager;->onWallpaperBitmapChanged(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isBPAnimLevel(Z)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$setWallpaperBlurBitmap$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, p1, v3}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$setWallpaperBlurBitmap$1;-><init>(Lcom/oplus/systemui/notification/blur/ViewBlurManager;Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x2

    invoke-static {v0, v1, v3, v2, p0}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    :cond_1c
    return-void
.end method

.method public final updatePlatformBlurParams(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Z)V
    .registers 8

    if-eqz p1, :cond_62

    invoke-static {}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->getEntries()Lkotlin/enums/EnumEntries;

    move-result-object v0

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getCardType()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getView()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->resolveBlurMode(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Landroid/view/View;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;

    move-result-object v1

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->getBlurConfig()Lcom/oplusos/systemui/common/blurability/BlurConfig;

    move-result-object v3

    if-eqz p2, :cond_2a

    invoke-virtual {p0, v0, v1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->getMixConfig(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object p2

    invoke-virtual {v3, p2}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setPlatformMixConfig(Lcom/oplusos/systemui/common/blurability/BlurMixConfig;)V

    :cond_2a
    sget-object p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->SETTINGS:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-eq v0, p2, :cond_42

    sget-object p2, Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;->EXPAND_GROUP_BUTTON:Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;

    if-eq v0, p2, :cond_42

    sget-object p2, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {p2, v0, v1}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->getGradientStrokeLineParams(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/posteffect/params/GradientStrokeLineParams;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setGradientStrokeLineParam(Lcom/oplus/posteffect/params/GradientStrokeLineParams;)V

    invoke-virtual {p2, v0, v1}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->getInnerShadowParams(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;)Lcom/oplus/posteffect/params/InnerShadowParams;

    move-result-object p2

    invoke-virtual {v3, p2}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->setInnerShadowParams(Lcom/oplus/posteffect/params/InnerShadowParams;)V

    :cond_42
    sget-object p2, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->INSTANCE:Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;

    invoke-virtual {v3}, Lcom/oplusos/systemui/common/blurability/BlurConfig;->getPlatformMixConfig()Lcom/oplusos/systemui/common/blurability/BlurMixConfig;

    move-result-object v3

    invoke-virtual {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->useMotionBlur()Z

    move-result v4

    invoke-virtual {p2, v0, v1, v3, v4}, Lcom/oplus/systemui/notification/blur/NotificationPlatFormBlurParamsManager;->updateMirrorScale(Lcom/oplus/systemui/notification/blur/ViewBlurManager$CardType;Lcom/oplus/systemui/notification/row/material/NotificationBlurMode;Lcom/oplusos/systemui/common/blurability/BlurMixConfig;Z)V

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p2

    invoke-virtual {p2}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object p2

    new-instance v0, Lcom/oplus/systemui/notification/blur/ViewBlurManager$updatePlatformBlurParams$1$2;

    invoke-direct {v0, p1, v2}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$updatePlatformBlurParams$1$2;-><init>(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;Lkotlin/coroutines/Continuation;)V

    const/4 p1, 0x2

    invoke-static {p0, p2, v2, v0, p1}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    :cond_62
    return-void
.end method

.method public final updateResource()V
    .registers 3

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f071545

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->blurCornerRadius:F

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070c6b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->fullScreenBannerRadius:F

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    const v1, 0x7f060cbe

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->cardBlurColor:I

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    const v1, 0x7f0607d4

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    const v1, 0x7f0607d3

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    const v1, 0x7f060c8a

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->lowGaussianNormalCardMixedTopLayerColor:I

    iget-object v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->context:Landroid/content/Context;

    const v1, 0x7f060c89

    invoke-virtual {v0, v1}, Landroid/content/Context;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->lowGaussianNormalCardMixedBottomLayerColor:I

    return-void
.end method

.method public final updateRowsBlur()V
    .registers 7

    invoke-static {p0}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->isOnKeyGuard$default(Lcom/oplus/systemui/notification/blur/ViewBlurManager;)Z

    move-result v0

    sget-object v1, Lcom/oplusos/systemui/common/blurability/DebugTool;->INSTANCE:Lcom/oplusos/systemui/common/blurability/DebugTool;

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/blurability/DebugTool;->getLogBuffer()Lcom/android/systemui/log/LogBuffer;

    move-result-object v1

    if-eqz v1, :cond_1a

    sget-object v2, Lcom/android/systemui/log/core/LogLevel;->DEBUG:Lcom/android/systemui/log/core/LogLevel;

    const-string v3, "[enableKeyguardRowBlur] isOnKeyGuard="

    invoke-static {v3, v0}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const-string v5, "ViewBlurManager"

    invoke-virtual {v1, v5, v2, v3, v4}, Lcom/android/systemui/log/LogBuffer;->log(Ljava/lang/String;Lcom/android/systemui/log/core/LogLevel;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1a
    new-instance v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda2;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda2;-><init>(I)V

    iput-object p0, v1, Lcom/oplus/systemui/notification/blur/ViewBlurManager$$ExternalSyntheticLambda2;->f$0:Lcom/oplus/systemui/notification/blur/ViewBlurManager;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->actionForAllCards(Lkotlin/jvm/functions/Function2;)V

    iget-object v1, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->mediaCarouselControllerExImp:Lcom/oplus/media/MediaCarouselControllerExImp;

    invoke-virtual {v1}, Lcom/oplus/media/MediaCarouselControllerExImp;->getViewBlurProxy()Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;

    move-result-object v1

    if-eqz v1, :cond_3b

    if-eqz v0, :cond_36

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->refreshCardBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;)V

    return-void

    :cond_36
    sget-object p0, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;->INSTANCE:Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType$BlurTypeNon;

    invoke-virtual {v1, p0}, Lcom/oplusos/systemui/common/blurability/ViewBlurProxy;->setBlurType(Lcom/oplusos/systemui/common/blurability/ViewBlurProxy$BlurType;)V

    :cond_3b
    return-void
.end method

.method public final useMotionBlur()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/notification/blur/ViewBlurManager;->platformBlurManager:Ldagger/Lazy;

    invoke-interface {p0}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager;

    invoke-virtual {p0}, Lcom/android/systemui/panelanimation/platformblur/PlatformBlurManager;->getUseMotionBlur()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

