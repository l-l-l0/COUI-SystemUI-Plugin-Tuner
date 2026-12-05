.class public final Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;
.super Lcom/oplus/systemui/qs/base/util/ViewController;
.source "go/retraceme 777fc5197934b5583aa5fdc1722c105944f842fb970c6a9ffafbccbc8d2eef9f"

# interfaces
.implements Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher;
.implements Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;


# static fields
.field public static final Companion:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$Companion;

.field private static final TAG:Ljava/lang/String; = "OplusQSRootViewComponent"


# instance fields
.field public activePointerId:I

.field public final bottomArea:Landroid/view/ViewGroup;

.field public canSlideHToQSOnStatusBar:Z

.field private final cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

.field private final cellCalculatorListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellCalculatorListener$1;

.field private final cellConfigUpdateListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellConfigUpdateListener$1;

.field private final collapseQSPanelRunnable:Ljava/lang/Runnable;

.field private collapsedEndBlock:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0;"
        }
    .end annotation
.end field

.field public curRawFraction:F

.field private final dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;"
        }
    .end annotation
.end field

.field private final editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

.field private final editTopController:Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;

.field private exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

.field private expandAnimator:Landroid/animation/ValueAnimator;

.field public expandedFraction:F

.field public expandedHeight:F

.field public expectingSynthesizedDown:Z

.field private final fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

.field private final flingAnimationUtils$delegate:Lkotlin/Lazy;

.field private final fractionChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArraySet<",
            "Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$PanelFractionChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field public gestureWaitForTouchSlop:Z

.field public hasSceneQSCloseEnd:Z

.field public hasSetLayerType:Z

.field private headerView:Landroid/view/View;

.field public initialHeightOnTouch:F

.field public isAddingMode:Z

.field public isClosing:Z

.field public isEditMode:Z

.field public isExpanded:Z

.field public isGfxStart:Z

.field public isInPageIndicatorArea:Z

.field public isIntentCloseQs:Z

.field public final isLowGaussianLevel:Z

.field public isQsPullTraceStart:Z

.field public isScenarioTouch:Z

.field public isTouchDisabled:Z

.field public isTracking:Z

.field public isYTouchStart:Z

.field public lastExpandedHeight:F

.field private final lastPos:Landroid/graphics/PointF;

.field public launcherIntentExpand:Z

.field private final logBuffer:Lcom/android/systemui/log/LogBuffer;

.field private final longClickRunnable:Ljava/lang/Runnable;

.field public mLastEventSynthesizedDown:Z

.field private final nodes:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/oplus/systemui/plugins/qs/IQsComponent;",
            ">;"
        }
    .end annotation
.end field

.field private final oplusGcSupressionExt:Loplus/util/IOplusGcSupressionExt;

.field public final otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

.field public final otherTilesLandLeftContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

.field public final pageIndicatorParent:Landroid/view/ViewGroup;

.field public panelClosedOnDown:Z

.field private final panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public panelNegY:F

.field private personalContainerRect:Landroid/graphics/Rect;

.field public final personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

.field private final privacyBottomMargin$delegate:Lkotlin/Lazy;

.field private final privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

.field private final qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

.field public qsDisabled:Z

.field private final qsElementEndListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementEndListener$1;

.field private final qsElementShowingChangeListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementShowingChangeListener$1;

.field private final qsMoreButtonPopupWindowController:Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;

.field private final qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

.field private final qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

.field private final qsPanelExpandFractionListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;

.field private final qsPersonalComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

.field private final qsPrivacyComponent:Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;

.field private final qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

.field private final qsScenarioAnimListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsScenarioAnimListener$1;

.field public final qsStatusBar:Landroid/view/View;

.field public final quickEntrance:Landroidx/constraintlayout/widget/ConstraintLayout;

.field public smallestScreenWidth:I

.field private final statusBarContainer:Landroid/view/ViewGroup;

.field private final statusBarHeader:Lcom/android/systemui/plugins/qs/QSElement;

.field private final stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

.field private final tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

.field private final touchDownPoint:Landroid/graphics/PointF;

.field public final touchSlop:I

.field private final transitionProperties$delegate:Lkotlin/Lazy;

.field private final velocityTracker$delegate:Lkotlin/Lazy;

.field private viewpagerRect:Landroid/graphics/Rect;

.field public yVelocity:F


# direct methods
.method public static $r8$lambda$CZFCS0XhN003hG2l4EpGkKXImho(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lkotlin/Unit;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;->resetTranslationYExpand()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static $r8$lambda$eHalvMl-PSiwpuEVXkzjvKihcEQ(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;F)Lkotlin/Unit;
    .registers 7

    const v0, 0x3f666666    # 0.9f

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt___RangesKt;->coerceIn(FFF)F

    move-result v2

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPersonalComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    iget-object v3, v3, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->isTileDataEmpty()Z

    move-result v3

    const v4, 0x3dccccd0    # 0.100000024f

    if-eqz v3, :cond_19

    sub-float/2addr p1, v0

    div-float/2addr p1, v4

    goto :goto_1a

    :cond_19
    move p1, v1

    :goto_1a
    sub-float v0, v2, v0

    div-float/2addr v0, v4

    sub-float/2addr v1, v0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v2, v1, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setTileZoneScaleInfo(FFFZ)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$Companion;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/oplus/systemui/plugins/qs/OplusQSRootView;Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSLeftBTilesComponent;Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;Lcom/oplus/systemui/plugins/qs/customize/component/QSEmptyListTipComponent;Landroid/view/ViewGroup;Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;Lcom/android/systemui/plugins/qs/QSElement;Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;Lcom/oplus/systemui/plugins/qs/addtile/AddTileComponent;Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;Lcom/oplus/systemui/plugins/qs/CellAreaProvider;Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSDragComponent;Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;Lcom/android/systemui/log/LogBuffer;)V
    .registers 50
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/oplus/systemui/plugins/qs/OplusQSRootView;",
            "Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;",
            "Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;",
            "Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSLeftBTilesComponent;",
            "Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;",
            "Lcom/oplus/systemui/plugins/qs/customize/component/QSEmptyListTipComponent;",
            "Landroid/view/ViewGroup;",
            "Landroidx/constraintlayout/widget/ConstraintLayout;",
            "Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;",
            "Lcom/android/systemui/plugins/qs/QSElement;",
            "Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;",
            "Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;",
            "Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;",
            "Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;",
            "Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;",
            "Lcom/oplus/systemui/plugins/qs/addtile/AddTileComponent;",
            "Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;",
            "Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;",
            "Lcom/oplus/systemui/plugins/qs/CellAreaProvider;",
            "Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSDragComponent;",
            "Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;",
            "Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;",
            "Lcom/android/systemui/log/LogBuffer;",
            ")V"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p5

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p12

    move-object/from16 v6, p13

    move-object/from16 v7, p14

    move-object/from16 v9, p15

    invoke-direct/range {p0 .. p1}, Lcom/oplus/systemui/qs/base/util/ViewController;-><init>(Landroid/view/View;)V

    iput-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPersonalComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    move-object/from16 v10, p3

    iput-object v10, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    iput-object v2, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    iput-object v3, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    iput-object v4, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object/from16 v11, p9

    iput-object v11, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    move-object/from16 v11, p10

    iput-object v11, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarHeader:Lcom/android/systemui/plugins/qs/QSElement;

    move-object/from16 v12, p11

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    iput-object v5, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

    iput-object v6, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPrivacyComponent:Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;

    iput-object v7, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

    iput-object v9, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editTopController:Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;

    move-object/from16 v13, p17

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    move-object/from16 v13, p18

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    move-object/from16 v13, p19

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    move-object/from16 v13, p21

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsMoreButtonPopupWindowController:Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;

    move-object/from16 v13, p22

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    move-object/from16 v13, p23

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->logBuffer:Lcom/android/systemui/log/LogBuffer;

    new-instance v13, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v13}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v13, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v8}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v14

    iput v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchSlop:I

    const/high16 v14, 0x3f800000    # 1.0f

    iput v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    new-instance v15, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;

    const/4 v12, 0x0

    invoke-direct {v15, v12}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object v8, v15, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {v15}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v15

    iput-object v15, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyBottomMargin$delegate:Lkotlin/Lazy;

    const/4 v15, 0x1

    iput-boolean v15, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelClosedOnDown:Z

    iget v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    iput v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->initialHeightOnTouch:F

    new-instance v14, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;

    invoke-direct {v14, v15}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object v8, v14, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {v14}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v14

    iput-object v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->flingAnimationUtils$delegate:Lkotlin/Lazy;

    const/4 v14, -0x1

    iput v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->activePointerId:I

    new-instance v14, Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-direct {v14}, Landroidx/constraintlayout/widget/ConstraintSet;-><init>()V

    iput-object v14, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    new-instance v15, Landroid/graphics/PointF;

    invoke-direct {v15}, Landroid/graphics/PointF;-><init>()V

    iput-object v15, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    new-instance v15, Landroid/graphics/PointF;

    const/high16 v12, -0x40800000    # -1.0f

    invoke-direct {v15, v12, v12}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v15, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda2;

    const/4 v15, 0x0

    invoke-direct {v12, v15}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-static {v12}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v12

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->velocityTracker$delegate:Lkotlin/Lazy;

    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12}, Landroid/graphics/Rect;-><init>()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->viewpagerRect:Landroid/graphics/Rect;

    new-instance v12, Landroid/graphics/Rect;

    invoke-direct {v12}, Landroid/graphics/Rect;-><init>()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerRect:Landroid/graphics/Rect;

    const-class v12, Loplus/util/IOplusGcSupressionExt;

    invoke-static {v12}, Lsystem/ext/loader/core/ExtLoader;->create(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Loplus/util/IOplusGcSupressionExt;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->oplusGcSupressionExt:Loplus/util/IOplusGcSupressionExt;

    invoke-virtual {v8}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v12

    const/4 v15, 0x0

    invoke-static {v12, v15}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isLowGaussianLevel(Landroid/content/Context;Z)Z

    move-result v12

    if-nez v12, :cond_e2

    invoke-static {}, Lcom/oplusos/systemui/common/util/ScrimUtil;->isClassicAnimLevel()Z

    move-result v12

    if-eqz v12, :cond_e0

    goto :goto_e2

    :cond_e0
    move v12, v15

    goto :goto_e3

    :cond_e2
    :goto_e2
    const/4 v12, 0x1

    :goto_e3
    iput-boolean v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isLowGaussianLevel:Z

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelExpandFractionListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsScenarioAnimListener$1;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsScenarioAnimListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsScenarioAnimListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsScenarioAnimListener$1;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementShowingChangeListener$1;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementShowingChangeListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsElementShowingChangeListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementShowingChangeListener$1;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementEndListener$1;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementEndListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsElementEndListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementEndListener$1;

    new-instance v12, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v12}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fractionChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;

    move-object/from16 p18, v13

    const/4 v13, 0x2

    invoke-direct {v12, v13}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;-><init>(I)V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->longClickRunnable:Ljava/lang/Runnable;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;

    const/4 v13, 0x1

    invoke-direct {v12, v13}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;-><init>(I)V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapseQSPanelRunnable:Ljava/lang/Runnable;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellCalculatorListener$1;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellCalculatorListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellCalculatorListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellCalculatorListener$1;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellConfigUpdateListener$1;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellConfigUpdateListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellConfigUpdateListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellConfigUpdateListener$1;

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda2;

    const/4 v13, 0x1

    invoke-direct {v12, v13}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda2;-><init>(I)V

    invoke-static {v12}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v12

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->transitionProperties$delegate:Lkotlin/Lazy;

    const-string v12, "init"

    const-string v13, "QuickSettings"

    move-object/from16 v16, v14

    const-string v14, "OplusQSRootViewComponent"

    const/4 v15, 0x0

    const/16 v10, 0x8

    invoke-static {v13, v14, v12, v15, v10}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    new-instance v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$TouchHandler;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-object v8, v12, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$TouchHandler;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v12}, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;->setOnTouchListener(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$TouchHandler;)V

    const v12, 0x7f0a0ab9

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroidx/recyclerview/widget/COUIRecyclerView;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const v12, 0x7f0a0a58

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroidx/recyclerview/widget/COUIRecyclerView;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const v12, 0x7f0a0a59

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroidx/recyclerview/widget/COUIRecyclerView;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesLandLeftContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const v12, 0x7f0a0bb9

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Lcom/coui/appcompat/indicator/COUIPageIndicator;

    const v12, 0x7f0a0bba

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/view/ViewGroup;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->pageIndicatorParent:Landroid/view/ViewGroup;

    const v12, 0x7f0a0bbe

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->quickEntrance:Landroidx/constraintlayout/widget/ConstraintLayout;

    const v12, 0x7f0a0b6e

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/view/ViewGroup;

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    const v12, 0x7f0a0b8d

    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-object v12, v15

    const/4 v15, 0x7

    move-object/from16 v18, v16

    const/16 v16, 0x0

    move-object/from16 v19, v12

    const/4 v12, 0x0

    move-object/from16 v20, v13

    const/4 v13, 0x0

    move-object/from16 v21, v14

    const/4 v14, 0x0

    move-object/from16 v22, p18

    move-object/from16 v23, v18

    move-object/from16 v25, v20

    move-object/from16 v24, v21

    const/4 v10, 0x0

    invoke-static/range {v11 .. v16}, Lcom/android/systemui/plugins/qs/QSElement;->createView$default(Lcom/android/systemui/plugins/qs/QSElement;Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;ZZILjava/lang/Object;)Landroid/view/View;

    move-result-object v12

    iput-object v12, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->headerView:Landroid/view/View;

    const v11, 0x7f0a0bca

    invoke-virtual {v0, v11}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsStatusBar:Landroid/view/View;

    const/4 v12, 0x0

    move-object/from16 v11, p10

    invoke-static/range {v11 .. v16}, Lcom/android/systemui/plugins/qs/QSElement;->createView$default(Lcom/android/systemui/plugins/qs/QSElement;Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;ZZILjava/lang/Object;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v11

    instance-of v12, v11, Landroid/view/ViewGroup;

    if-eqz v12, :cond_202

    move-object v15, v11

    check-cast v15, Landroid/view/ViewGroup;

    goto :goto_203

    :cond_202
    const/4 v15, 0x0

    :goto_203
    if-eqz v15, :cond_208

    invoke-virtual {v15}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_208
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x3f800000    # 1.0f

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {v0, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v21

    move-object/from16 v0, v23

    invoke-virtual {v0, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual/range {p3 .. p3}, Landroid/widget/FrameLayout;->getId()I

    move-result v17

    const/16 v19, 0x0

    const/16 v20, 0x7

    const/16 v18, 0x7

    move-object/from16 v16, v0

    invoke-virtual/range {v16 .. v21}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    invoke-virtual/range {p3 .. p3}, Landroid/widget/FrameLayout;->getId()I

    move-result v17

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v19

    const/16 v20, 0x3

    invoke-direct {v8}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getPrivacyBottomMargin()I

    move-result v21

    const/16 v18, 0x4

    invoke-virtual/range {v16 .. v21}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    invoke-virtual {v0, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual/range {p11 .. p11}, Lcom/oplus/systemui/qs/base/util/ViewController;->init()V

    move-object/from16 v0, v22

    invoke-virtual {v0, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p4

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, p6

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v7, p16

    invoke-virtual {v0, v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v9, p20

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_275
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_288

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v1, v8}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->injectHostAbility(Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;)V

    invoke-interface {v1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->startComponent()V

    goto :goto_275

    :cond_288
    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->initNodes(Ljava/util/Collection;)V

    new-instance v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v8, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda8;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2af

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v3, v0}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->setEmptyTouchListener(Lkotlin/jvm/functions/Function1;)V

    goto :goto_29f

    :cond_2af
    sget-object v0, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->Companion:Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;->getInstance()Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;

    move-result-object v0

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setQsRootView(Landroid/view/ViewGroup;)V

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setStatusBarContainerView(Landroid/view/ViewGroup;)V

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;->getView()Lcom/oplus/systemui/plugins/qs/quickentrance/ui/view/OplusQSQuickEntranceContainerView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setQsQuickEntranceContainerView(Landroid/view/ViewGroup;)V

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setPrivacyContainerView(Landroid/view/ViewGroup;)V

    new-instance v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;

    const/4 v3, 0x3

    invoke-direct {v1, v3}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object v8, v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setQuickEntranceTranslationYReset(Lkotlin/jvm/functions/Function0;)V

    invoke-virtual {v0, v10}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setStarted(Z)V

    iget v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    cmpg-float v1, v12, v1

    if-nez v1, :cond_2e6

    const/4 v12, 0x1

    goto :goto_2e7

    :cond_2e6
    move v12, v10

    :goto_2e7
    invoke-virtual {v0, v12}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setStarted(Z)V

    new-instance v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$initTemporarilyInfoManager$1$2;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$initTemporarilyInfoManager$1$2;->$this_apply:Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;

    iput-object v8, v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$initTemporarilyInfoManager$1$2;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v8, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->addPanelFractionChangeListener(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$PanelFractionChangeListener;)V

    const-string v0, "initCellCalculatorManager"

    move-object/from16 v3, v24

    move-object/from16 v4, v25

    const/16 v1, 0x8

    const/4 v12, 0x0

    invoke-static {v4, v3, v0, v12, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellConfigUpdateListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellConfigUpdateListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->addConfigUpdateListener(Lcom/oplus/systemui/plugins/qs/CellConfigUpdateListener;)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->updateCellAreaConfig()V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->Companion:Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;

    invoke-virtual {v8}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v0

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->setCellAreaProvider(Lcom/oplus/systemui/plugins/qs/ICellAreaProvider;)V

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellCalculatorListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellCalculatorListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->addCellCalculatorListener(Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellCalculatorListener;)V

    const-string v0, "initTileColorfulConfig"

    const/16 v1, 0x8

    invoke-static {v4, v3, v0, v12, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->updateColorfulConfigEnable()V

    iget-object v11, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPrivacyComponent:Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

    iget-object v3, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPersonalComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    iget-object v4, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    iget-object v5, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

    iget-object v6, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editTopController:Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;

    filled-new-array/range {v0 .. v9}, [Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt__CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->init(Ljava/util/List;)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;->getQsMoreButtonPopupWindowController()Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;->setHostAbility(Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    new-instance v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$2;

    const-string/jumbo v2, "tryStopGfx()V"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-class v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    const-string/jumbo v6, "tryStopGfx"

    move-object/from16 p1, v1

    move-object/from16 p6, v2

    move/from16 p7, v3

    move/from16 p2, v4

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    move-object/from16 p3, v8

    invoke-direct/range {p1 .. p7}, Lkotlin/jvm/internal/FunctionReference;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->setSpringEndAction(Lkotlin/jvm/functions/Function0;)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    new-instance v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$3;

    const-string v2, "cancelAnimationOnNumChange()V"

    const-class v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    const-string v6, "cancelAnimationOnNumChange"

    move-object/from16 p1, v1

    move-object/from16 p6, v2

    move-object/from16 p4, v5

    move-object/from16 p5, v6

    invoke-direct/range {p1 .. p7}, Lkotlin/jvm/internal/FunctionReference;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->setNumChangeCancelAction(Lkotlin/jvm/functions/Function0;)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

    new-instance v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object v8, v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;->setPanelNegYGetter(Lkotlin/jvm/functions/Function0;)V

    iget-object v0, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v1, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsScenarioAnimListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsScenarioAnimListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->addCallback(Lcom/oplusos/systemui/common/scenario/QSScenarioAnimListener;)V

    iget-object v15, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v15, :cond_3ad

    move-object v15, v12

    :cond_3ad
    new-instance v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$5;

    invoke-direct {v0, v10}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$5;-><init>(I)V

    invoke-virtual {v15, v0}, Landroid/view/ViewGroup;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    iget-object v15, v8, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v15, :cond_3ba

    move-object v15, v12

    :cond_3ba
    new-instance v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$5;

    const/4 v13, 0x1

    invoke-direct {v0, v13}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$5;-><init>(I)V

    invoke-virtual {v15, v0}, Landroid/view/ViewGroup;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    return-void
.end method

.method public static final access$addMovement(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Landroid/view/MotionEvent;I)V
    .registers 5

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr p2, v1

    invoke-virtual {p1, v0, p2}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    neg-float p0, v0

    neg-float p2, p2

    invoke-virtual {p1, p0, p2}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    return-void
.end method

.method public static final access$canScrollX(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Landroid/view/MotionEvent;)Z
    .registers 4

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-nez v0, :cond_5

    goto :goto_23

    :cond_5
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpl-float p0, v0, p0

    if-gtz p0, :cond_25

    :goto_23
    const/4 p0, 0x1

    return p0

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method public static final access$endMotionEvent(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Landroid/view/MotionEvent;FF)V
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const-string v4, "endMotionEvent actionMasked:"

    invoke-static {v3, v4}, Landroidx/appcompat/widget/ListPopupWindow$$ExternalSyntheticOutline0;->m(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "QuickSettings"

    const-string v5, "OplusQSRootViewComponent"

    const/4 v6, 0x0

    const/16 v7, 0x8

    invoke-static {v4, v5, v3, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v3, -0x1

    iput v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->activePointerId:I

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    sub-float v3, v1, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v8, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchSlop:I

    int-to-float v8, v8

    cmpl-float v3, v3, v8

    const/4 v9, 0x0

    if-gtz v3, :cond_40

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float v3, v2, v3

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v8

    if-lez v3, :cond_3e

    goto :goto_40

    :cond_3e
    move v3, v9

    goto :goto_41

    :cond_40
    :goto_40
    const/4 v3, 0x1

    :goto_41
    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v8

    if-nez v8, :cond_4f

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyExpanded()Z

    move-result v8

    if-nez v8, :cond_4f

    const/4 v8, 0x1

    goto :goto_50

    :cond_4f
    move v8, v9

    :goto_50
    iget-boolean v11, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    if-eqz v11, :cond_5a

    iget-boolean v11, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isYTouchStart:Z

    if-eqz v11, :cond_5a

    const/4 v11, 0x1

    goto :goto_5b

    :cond_5a
    move v11, v9

    :goto_5b
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v12

    iget-boolean v13, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->canSlideHToQSOnStatusBar:Z

    const-string v14, ", x:"

    const-string v15, ", y:"

    const-string v10, "endMotionEvent, event:"

    invoke-static {v1, v12, v10, v14, v15}, Lcom/android/systemui/biometrics/udfps/NormalizedTouchData$$ExternalSyntheticOutline0;->m(FILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v12, ", isValidTouch:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, ", canTracking:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ", isTrackingYTouch:"

    const-string v14, ", canSlideHToQSOnStatusBar:"

    invoke-static {v12, v14, v10, v8, v11}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)V

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v5, v10, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v10, 0x3

    if-nez v11, :cond_b7

    if-nez v3, :cond_b7

    if-nez v8, :cond_b7

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-ne v3, v10, :cond_9a

    goto :goto_b7

    :cond_9a
    invoke-virtual {v0, v9}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStopped$1(Z)V

    iget-boolean v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    if-eqz v1, :cond_a6

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitAddingMode(Z)Z

    goto :goto_b0

    :cond_a6
    iget-boolean v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    if-nez v1, :cond_b0

    const-string/jumbo v1, "onEmptySpaceClick"

    invoke-virtual {v0, v9, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapseQSPanel(ZLjava/lang/String;)V

    :cond_b0
    :goto_b0
    const-string v1, "endMotionEvent, onEmptySpaceClick"

    invoke-static {v4, v5, v1, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    goto/16 :goto_18c

    :cond_b7
    :goto_b7
    invoke-direct {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object v3

    const/16 v8, 0x3e8

    invoke-virtual {v3, v8}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    invoke-direct {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v3

    invoke-direct {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v8

    float-to-double v11, v8

    invoke-direct {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v8

    float-to-double v13, v8

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    double-to-float v8, v11

    invoke-virtual {v0, v3, v8}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->shouldExpand(FF)Z

    move-result v11

    iget-boolean v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->canSlideHToQSOnStatusBar:Z

    if-nez v12, :cond_102

    iget-object v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v12}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isInXOverscroll()Z

    move-result v12

    if-nez v12, :cond_102

    iget-boolean v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-eqz v12, :cond_102

    const-string v12, "endMotionEvent, first call shouldExpand:"

    invoke-static {v12, v11}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v11

    invoke-static {v4, v5, v11, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v12, 0x1

    invoke-virtual {v0, v3, v1, v2, v12}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->shouldExpand(FFFZ)Z

    move-result v1

    goto :goto_104

    :cond_102
    const/4 v12, 0x1

    move v1, v11

    :goto_104
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-ne v2, v10, :cond_118

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isDraggingX()Z

    move-result v2

    if-eqz v2, :cond_118

    const-string v1, "closing is intercept by DraggingX, cancel expand"

    invoke-static {v4, v5, v1, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    move v1, v12

    :cond_118
    iget-boolean v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    iget-boolean v10, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelClosedOnDown:Z

    iget-boolean v11, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->canSlideHToQSOnStatusBar:Z

    iget v13, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-boolean v14, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->launcherIntentExpand:Z

    const-string v15, ", vel: "

    const-string v12, ", vectorVel: "

    const-string v9, "endMotionEvent, expand: "

    invoke-static {v9, v1, v15, v3, v12}, Lcom/android/systemui/shade/NotificationPanelViewController$$ExternalSyntheticOutline0;->m(Ljava/lang/String;ZLjava/lang/String;FLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v9, "  isClosing="

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " panelClosedOnDown="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " canSlideHToQSOnStatusBar="

    const-string v9, " expandedFraction="

    invoke-static {v2, v9, v3, v10, v11}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)V

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " launcherIntentExpand="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v5, v2, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-boolean v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    if-eqz v2, :cond_162

    if-eqz v1, :cond_162

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    move-object/from16 v3, p1

    invoke-interface {v2, v3}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->gpuBoomForTouchEvent(Landroid/view/MotionEvent;)V

    :cond_162
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStopped$1(Z)V

    iget-boolean v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->launcherIntentExpand:Z

    if-eqz v2, :cond_16c

    const/4 v10, 0x1

    goto :goto_16d

    :cond_16c
    move v10, v1

    :goto_16d
    iget-boolean v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isScenarioTouch:Z

    if-eqz v1, :cond_17a

    if-nez v10, :cond_17a

    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->flingToScenario(Ljava/lang/Boolean;)V

    :cond_17a
    invoke-virtual {v0, v8, v10}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->flingQS(FZ)V

    invoke-virtual {v0, v10}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->resetExtraFakeTranslationY(Z)Z

    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->startRebound()V

    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    invoke-interface {v1, v2, v10}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->notifySeparateQSEndMotionEvent(FZ)V

    :goto_18c
    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->resetTouch()V

    invoke-direct {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    return-void
.end method

.method public static final synthetic access$getCollapsedEndBlock$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lkotlin/jvm/functions/Function0;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    return-object p0
.end method

.method public static final synthetic access$getDragHelper$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    return-object p0
.end method

.method public static final synthetic access$getEditModeSwitchAnimationManager$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    return-object p0
.end method

.method public static final synthetic access$getExitEditRunnableAfterDragAnim$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getExpandAnimator$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Landroid/animation/ValueAnimator;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method public static final synthetic access$getLastPos$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Landroid/graphics/PointF;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    return-object p0
.end method

.method public static final synthetic access$getLongClickRunnable$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->longClickRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static final synthetic access$getMaxPanelHeight(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)I
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getMaxPanelHeight()I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getNodes$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method public static final synthetic access$getOplusGcSupressionExt$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Loplus/util/IOplusGcSupressionExt;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->oplusGcSupressionExt:Loplus/util/IOplusGcSupressionExt;

    return-object p0
.end method

.method public static final synthetic access$getPrivacyView$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    return-object p0
.end method

.method public static final synthetic access$getQsBottomComponent$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

    return-object p0
.end method

.method public static final synthetic access$getQsOtherTilesComponent$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    return-object p0
.end method

.method public static final synthetic access$getStub$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    return-object p0
.end method

.method public static final synthetic access$getTouchDownPoint$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Landroid/graphics/PointF;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    return-object p0
.end method

.method public static final synthetic access$getVelocityTracker(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Landroid/view/VelocityTracker;
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object p0

    return-object p0
.end method

.method public static final access$handleLargeScreenRotation(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)V
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isLargeScreen()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_33

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditMode(Z)Z

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->updateCellAreaConfig()V

    const-string/jumbo v1, "rotationChanged"

    invoke-virtual {p0, v1, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updateResource(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->enableRecyclerViewHeightAnimation()V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hideCouiPopup()Z

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->reset(Ljava/lang/String;)V

    :cond_33
    return-void
.end method

.method public static final access$initDownEvent(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Landroid/view/MotionEvent;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_1b

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expectingSynthesizedDown:Z

    const-string v0, "initDownEvent expectingSynthesizedDown="

    invoke-static {v0, p1}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    invoke-static {v2, v3, p1, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expectingSynthesizedDown:Z

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->mLastEventSynthesizedDown:Z

    return-void
.end method

.method public static final access$isNtfVisibleOnUnlock(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)Z
    .registers 2

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->getNtIsFullCollapsed()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isKeyguardShowing()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isKeyguardOccluded()Z

    move-result p0

    if-eqz p0, :cond_1a

    :cond_18
    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static final access$onSecondaryPointerUp(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Landroid/view/MotionEvent;)V
    .registers 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iget v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->activePointerId:I

    if-ne v1, v2, :cond_50

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->activePointerId:I

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getVelocityTracker()Landroid/view/VelocityTracker;

    move-result-object v1

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->clear()V

    :cond_20
    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v2

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    sub-float/2addr v2, v3

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result p1

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v3

    sub-float/2addr p1, v0

    invoke-virtual {v1, v2, p1}, Landroid/graphics/PointF;->set(FF)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v1, v0}, Landroid/graphics/PointF;->set(FF)V

    iget p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    iput p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->initialHeightOnTouch:F

    :cond_50
    return-void
.end method

.method public static final access$resetScrollIfNoDownEvent(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Landroid/view/MotionEvent;I)V
    .registers 6

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/high16 v2, -0x40800000    # -1.0f

    cmpg-float v1, v1, v2

    if-nez v1, :cond_2d

    iget v0, v0, Landroid/graphics/PointF;->y:F

    cmpg-float v0, v0, v2

    if-nez v0, :cond_2d

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->startExpandMotion(Landroid/view/MotionEvent;IZ)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result p1

    if-eqz p1, :cond_2d

    const-string/jumbo p1, "resetScrollIfNoDownEvent"

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->reset(Ljava/lang/String;)V

    const/4 p0, 0x0

    const/16 p1, 0x8

    const-string p2, "QuickSettings"

    const-string v0, "OplusQSRootViewComponent"

    const-string/jumbo v1, "resetScrollIfNoDownEvent no down event, call reset!"

    invoke-static {p2, v0, v1, p0, p1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    :cond_2d
    return-void
.end method

.method public static final synthetic access$setCollapsedEndBlock$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    return-void
.end method

.method public static final synthetic access$setExitEditRunnableAfterDragAnim$p(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;)V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    return-void
.end method

.method public static final synthetic access$setPanelClosedOnDown(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setPanelClosedOnDown(Z)V

    return-void
.end method

.method public static final access$updateColor(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V
    .registers 3

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarHeader:Lcom/android/systemui/plugins/qs/QSElement;

    invoke-interface {v0, p1}, Lcom/android/systemui/plugins/qs/QSElement;->updateColor(Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPrivacyComponent:Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/privacy/OplusQSPrivacyComponent;->updateColor(Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;->updateColor(Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0, p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->updateColor(Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V

    goto :goto_15

    :cond_25
    return-void
.end method

.method public static final access$updateTextSize(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Z)V
    .registers 6

    sget-object v0, Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig;->Companion:Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig$Companion;

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig;->getSpecialLanguageTextScaleHelper()Lcom/oplus/systemui/qs/base/util/SpecialLanguageTextScaleHelper;

    move-result-object v1

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Lcom/oplus/systemui/qs/base/util/SpecialLanguageTextScaleHelper;->isNeedUpdateScale(Landroid/content/Context;Z)Z

    move-result p1

    if-eqz p1, :cond_4f

    sget-object p1, Lcom/oplus/systemui/plugins/qs/OplusSeparateQSPluginImpl;->Companion:Lcom/oplus/systemui/plugins/qs/OplusSeparateQSPluginImpl$Companion;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/OplusSeparateQSPluginImpl$Companion;->getProxy()Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    move-result-object p1

    if-eqz p1, :cond_25

    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->getInitialDisplayDensity()I

    move-result p1

    goto :goto_33

    :cond_25
    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    :goto_33
    int-to-float v2, p1

    const/high16 v3, 0x43200000    # 160.0f

    div-float/2addr v2, v3

    invoke-virtual {v1, v2, p1}, Lcom/oplus/systemui/qs/base/util/SpecialLanguageTextScaleHelper;->calculatorSystemScale(FI)F

    move-result p1

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/tile/TextSizeConfig;->updateScale(F)V

    sget-object p0, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->Companion:Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;->getInstance()Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;

    move-result-object p0

    invoke-virtual {p0, p1, v1, v2}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->updateTemporarilyViewTextSize(FLcom/oplus/systemui/qs/base/util/SpecialLanguageTextScaleHelper;F)V

    :cond_4f
    return-void
.end method

.method private final getFlingAnimationUtils()Lcom/oplus/systemui/plugins/qs/util/FlingAnimationUtils;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->flingAnimationUtils$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/util/FlingAnimationUtils;

    return-object p0
.end method

.method private final getMaxPanelHeight()I
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getMeasuredHeight()I

    move-result p0

    return p0
.end method

.method private final getPrivacyBottomMargin()I
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyBottomMargin$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method private final getTransitionProperties()Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->transitionProperties$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;

    return-object p0
.end method

.method private final getVelocityTracker()Landroid/view/VelocityTracker;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->velocityTracker$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/VelocityTracker;

    return-object p0
.end method

.method private final setClosing(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-eq v0, p1, :cond_37

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->setShouldInterceptScroll(Z)V

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->getUseMotionBlur()Z

    move-result p1

    if-nez p1, :cond_29

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isKeyguardShowing()Z

    move-result p1

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isKeyguardOccluded()Z

    move-result p1

    if-eqz p1, :cond_29

    :cond_27
    const/4 p1, 0x1

    goto :goto_2a

    :cond_29
    const/4 p1, 0x0

    :goto_2a
    iget-object p0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getRootView()Landroid/view/View;

    move-result-object p0

    const-string v0, "isClosing"

    invoke-static {p1, p0, v0}, Lcom/oplusos/systemui/common/util/NotificationShadeRegionHelper;->setTouchExclusionRegion(ZLandroid/view/View;Ljava/lang/String;)Z

    :cond_37
    return-void
.end method

.method private final setExpandedFraction(F)V
    .registers 5

    iget v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_7

    goto :goto_40

    :cond_7
    iput p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fractionChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt___CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_15
    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$PanelFractionChangeListener;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$initTemporarilyInfoManager$1$2;

    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$initTemporarilyInfoManager$1$2;->$this_apply:Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;

    invoke-virtual {v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->getQsRootView()Landroid/view/ViewGroup;

    move-result-object v2

    iget-object v0, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$initTemporarilyInfoManager$1$2;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    iget-object v0, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v0, p1

    if-nez v0, :cond_3b

    const/4 v0, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v0, 0x0

    :goto_3c
    invoke-virtual {v1, v0}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setStarted(Z)V

    goto :goto_15

    :cond_40
    :goto_40
    return-void
.end method

.method private final setLayerType(Z)V
    .registers 4

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hasSetLayerType:Z

    if-eq v0, p1, :cond_21

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hasSetLayerType:Z

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v1, p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->setLayerType(Z)V

    goto :goto_c

    :cond_1c
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;->setLayerType(Z)V

    :cond_21
    return-void
.end method

.method private final setListening(Z)V
    .registers 7

    const-string/jumbo v0, "setListening: "

    invoke-static {v0, p1}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    const-string v3, "QuickSettings"

    const-string v4, "OplusQSRootViewComponent"

    invoke-static {v3, v4, v0, v1, v2}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusSeparateClickTileManager;->Companion:Lcom/oplus/systemui/plugins/qs/OplusSeparateClickTileManager$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusSeparateClickTileManager$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusSeparateClickTileManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/OplusSeparateClickTileManager;->setListening(Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v1, p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->setListening(Z)V

    goto :goto_20

    :cond_30
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarHeader:Lcom/android/systemui/plugins/qs/QSElement;

    invoke-interface {p0, p1}, Lcom/android/systemui/plugins/qs/QSElement;->setListening(Z)V

    return-void
.end method

.method private final setPanelClosedOnDown(Z)V
    .registers 3

    sput-boolean p1, Lcom/oplusos/systemui/common/util/GlobalUtils;->panelClosedOnDown:Z

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelClosedOnDown:Z

    if-eq v0, p1, :cond_8

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelClosedOnDown:Z

    :cond_8
    return-void
.end method

.method private final setPanelNegY(F)V
    .registers 3

    iget v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelNegY:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_7

    goto :goto_1f

    :cond_7
    iput p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelNegY:F

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->updateNodeTranslationY()V

    goto :goto_f

    :cond_1f
    :goto_1f
    return-void
.end method

.method private final setQsVisible(Z)V
    .registers 9

    const/16 v0, 0x8

    const/4 v1, 0x0

    const-string v2, "OplusQSRootViewComponent"

    const-string v3, "QuickSettings"

    const/4 v4, 0x0

    if-eqz p1, :cond_bc

    iget-object v5, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v5

    if-eqz v5, :cond_bc

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getRawFraction()F

    move-result p1

    const-string/jumbo v5, "setQsVisible: true rawFraction:"

    invoke-static {p1, v5}, Landroidx/core/view/insets/Protection$$ExternalSyntheticOutline0;->m(FLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, v2, p1, v1, v0}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;->updateElementLoc$1()V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isSecondElementVisible()Z

    move-result p1

    if-nez p1, :cond_34

    invoke-virtual {p0, v4, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->doTileZoneScale(ZZ)V

    :cond_34
    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->initStatusWhenExpandStarted()V

    iget-object p1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {p1, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setLayerType(Z)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTransitionAlpha(F)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;->setAlpha(F)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    invoke-direct {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setListening(Z)V

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isGfxStart:Z

    invoke-static {p1}, Lcom/oplusos/systemui/common/util/LogUtil;->setLogBufferDisabled(Z)V

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isQsPullTraceStart:Z

    const-string v0, "QS PULL"

    const/4 v1, 0x7

    const-wide/16 v2, 0x8

    invoke-static {v2, v3, v0, v1}, Landroid/os/Trace;->asyncTraceBegin(JLjava/lang/String;I)V

    const/16 v0, 0x190

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/PerformanceUtils;->notifySFAnimating(I)V

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_8e

    const-string v0, "Common"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8e

    const-string v0, "SystemUi--Common"

    const-string v1, "PerformanceUtils-->QSPanelAnimator QS Pull notifySFAnimating done"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_8e
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0, p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->restrainNavigationBarInvertColor(Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->startWaitAction()V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->oplusGcSupressionExt:Loplus/util/IOplusGcSupressionExt;

    const/4 v1, 0x3

    const/16 v2, 0xbb8

    invoke-interface {v0, v1, v2}, Loplus/util/IOplusGcSupressionExt;->callGcSupression(II)V

    sget-object v0, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr;->Companion:Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$Companion;

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$Companion;->getInstance()Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr;

    move-result-object v0

    sget-object v1, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$UafSceneEvent;->CONTROL_PANEL_SWITCH:Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$UafSceneEvent;

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr;->requestSysResource(Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$UafSceneEvent;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-boolean v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    iget v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateSeparateQSExpansion(FZZF)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p0, p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateSeparateQSExpandState(Z)V

    return-void

    :cond_bc
    if-nez p1, :cond_14f

    iget-object p1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_14f

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    if-nez p1, :cond_14f

    invoke-direct {p0, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setClosing(Z)V

    iput-boolean v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isIntentCloseQs:Z

    iget-object p1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    const/4 v5, 0x4

    invoke-virtual {p1, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    const/4 v5, 0x0

    invoke-virtual {p1, v5}, Landroid/widget/FrameLayout;->setTranslationX(F)V

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    if-nez p1, :cond_10e

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz p1, :cond_f0

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_f0

    goto :goto_10e

    :cond_f0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v6}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->checkEditModeAbnormal()Z

    move-result v6

    if-eqz v6, :cond_f4

    const-string p1, "checkEditModeAbnormal: "

    invoke-static {v3, v2, p1, v1, v0}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    invoke-virtual {p0, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->enterEditMode(Z)V

    :cond_10e
    :goto_10e
    invoke-virtual {p0, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditMode(Z)Z

    invoke-direct {p0, v5}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setExpandedFraction(F)V

    invoke-direct {p0, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setListening(Z)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getQsScenarioPullAnimator()Lcom/oplus/systemui/plugins/qs/animator/QSScenarioPullAnimator;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSScenarioPullAnimator;->resetScenarioAnimator()V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getRawFraction()F

    move-result p1

    const-string/jumbo v5, "setQsVisible: false rawFraction:"

    invoke-static {p1, v5}, Landroidx/core/view/insets/Protection$$ExternalSyntheticOutline0;->m(FLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, v2, p1, v1, v0}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getRawFraction()F

    move-result v0

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    iget v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    invoke-interface {p1, v0, v4, v1, v2}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateSeparateQSExpansion(FZZF)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p1, v4}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateSeparateQSExpandState(Z)V

    invoke-direct {p0, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setLayerType(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tryStopGfx()V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->onQsClosingEnd()V

    :cond_14f
    return-void
.end method


# virtual methods
.method public final addPanelFractionChangeListener(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$PanelFractionChangeListener;)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fractionChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final addScenarioAnimatorCallback(Lcom/oplusos/systemui/common/scenario/QSScenarioAnimListener;)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->addCallback(Lcom/oplusos/systemui/common/scenario/QSScenarioAnimListener;)V

    return-void
.end method

.method public bindTargetProperties(Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    invoke-virtual {v3}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->getTransitionName()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "status_bar_alpha_transition"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_23

    :cond_22
    move-object v1, v2

    :goto_23
    check-cast v1, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    if-eqz v1, :cond_36

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getTransitionProperties()Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;

    move-result-object v0

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    const-class v4, Lcom/oplus/systemui/qs/base/springtransition/FadeTransition;

    invoke-virtual {v0, v3, v4}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;->fetchTransitionProperty(Ljava/lang/Object;Ljava/lang/Class;)Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->addTargetProperty(Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;)V

    :cond_36
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    invoke-virtual {v3}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->getTransitionName()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "parent_translation_transition"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    goto :goto_56

    :cond_55
    move-object v1, v2

    :goto_56
    check-cast v1, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    if-eqz v1, :cond_69

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getTransitionProperties()Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;

    move-result-object v0

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    const-class v4, Lcom/oplus/systemui/qs/base/springtransition/BoundsTransition;

    invoke-virtual {v0, v3, v4}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;->fetchTransitionProperty(Ljava/lang/Object;Ljava/lang/Class;)Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->addTargetProperty(Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;)V

    :cond_69
    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isSplitAdd()Z

    move-result v0

    if-eqz v0, :cond_c4

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_79
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_93

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    invoke-virtual {v1}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->getTransitionName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "adding_transition_position"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_79

    move-object v2, v0

    :cond_93
    check-cast v2, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    if-eqz v2, :cond_c4

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getTransitionProperties()Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;

    move-result-object p1

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const-class v1, Lcom/oplus/systemui/qs/base/springtransition/TranslationXTransition;

    invoke-virtual {p1, v0, v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;->fetchTransitionProperty(Ljava/lang/Object;Ljava/lang/Class;)Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->addTargetProperty(Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getTransitionProperties()Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;

    move-result-object p1

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const-class v1, Lcom/oplus/systemui/qs/base/springtransition/ScaleXTransition;

    invoke-virtual {p1, v0, v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;->fetchTransitionProperty(Ljava/lang/Object;Ljava/lang/Class;)Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->addTargetProperty(Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getTransitionProperties()Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;

    move-result-object p1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const-class v0, Lcom/oplus/systemui/qs/base/springtransition/ScaleYTransition;

    invoke-virtual {p1, p0, v0}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/TransitionPropertiesCache;->fetchTransitionProperty(Ljava/lang/Object;Ljava/lang/Class;)Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;->addTargetProperty(Lcom/oplus/systemui/qs/base/springtransition/TransitionProperty;)V

    :cond_c4
    return-void
.end method

.method public final bringToFront$1()V
    .registers 4

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_f

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    if-eqz v0, :cond_25

    iget-object v1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v1

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-eq v1, v2, :cond_25

    iget-object p0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    :cond_25
    return-void
.end method

.method public final cancelAnimator()V
    .registers 2

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_7
    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapseQSPanelRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final clickTile(Landroid/content/ComponentName;)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->clickTile(Landroid/content/ComponentName;)V

    return-void
.end method

.method public final collapseQSPanel(ZLjava/lang/String;)V
    .registers 8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    const-string v3, "OplusQSRootViewComponent"

    const-string v4, "QuickSettings"

    if-nez v0, :cond_16

    const-string v0, "collapseQSPanel call by callFun="

    invoke-static {v0, p2}, Landroid/support/v4/content/FileProvider$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v3, v0, v2, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    :cond_16
    const-string/jumbo v0, "onEmptySpaceClick"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_24

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p2}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->stopHorizontalSlideSwitchOnCollapse()V

    :cond_24
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result p2

    if-eqz p2, :cond_32

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isFractionAnimationRunning()Z

    move-result p2

    if-eqz p2, :cond_51

    :cond_32
    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-nez p2, :cond_51

    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    if-nez p2, :cond_51

    if-eqz p1, :cond_4d

    const-string p1, "collapseQSPanel delayed"

    invoke-static {v4, v3, p1, v2, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object p1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapseQSPanelRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x78

    invoke-virtual {p1, p0, v0, v1}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_4d
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapseQSPanelInner()V

    return-void

    :cond_51
    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result p1

    if-eqz p1, :cond_80

    invoke-static {v4}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_80

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    iget p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isFractionAnimationRunning()Z

    move-result p0

    const-string v1, ",expandedFraction="

    const-string v2, " isClosing="

    const-string v3, "collapseQSPanel fail!isTracking="

    invoke-static {v3, p1, v1, p2, v2}, Lcom/android/systemui/shade/NotificationPanelViewController$$ExternalSyntheticOutline0;->m(Ljava/lang/String;ZLjava/lang/String;FLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ",isFractionAnimationRunning:"

    const-string v1, "OplusQSRootViewComponent-->"

    invoke-static {p2, v1, p1, v0, p0}, Lcom/android/systemui/application/impl/SystemUIApplicationImpl$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;ZZ)Ljava/lang/String;

    move-result-object p0

    const-string p1, "SystemUi--QuickSettings"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_80
    return-void
.end method

.method public final collapseQSPanelInner()V
    .registers 9

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerRect:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v4, :cond_12

    move-object v5, v2

    goto :goto_13

    :cond_12
    move-object v5, v4

    :goto_13
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getLeft()I

    move-result v5

    if-nez v4, :cond_1b

    move-object v6, v2

    goto :goto_1c

    :cond_1b
    move-object v6, v4

    :goto_1c
    invoke-virtual {v6}, Landroid/view/ViewGroup;->getTop()I

    move-result v6

    if-nez v4, :cond_24

    move-object v7, v2

    goto :goto_25

    :cond_24
    move-object v7, v4

    :goto_25
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getRight()I

    move-result v7

    if-nez v4, :cond_2c

    move-object v4, v2

    :cond_2c
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getBottom()I

    move-result v4

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/PointF;->x:F

    float-to-int v4, v4

    iget v0, v0, Landroid/graphics/PointF;->y:F

    float-to-int v0, v0

    invoke-virtual {v3, v4, v0}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-nez v0, :cond_49

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isInViewpagerArea(Landroid/graphics/PointF;)Z

    move-result v0

    if-eqz v0, :cond_4b

    :cond_49
    const/4 v0, 0x1

    goto :goto_4c

    :cond_4b
    move v0, v1

    :goto_4c
    iput-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isIntentCloseQs:Z

    const-string v0, "[resetCurrentPage]"

    const/16 v3, 0x8

    const-string v4, "QuickSettings"

    const-string v5, "OplusQSRootViewComponent"

    invoke-static {v4, v5, v0, v2, v3}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->resetCurrentPage()V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hideCouiPopup()Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->flingQS(FZ)V

    return-void
.end method

.method public final collapseQSPanelWithoutAnimate(ZLkotlin/jvm/functions/Function0;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function0;",
            ")V"
        }
    .end annotation

    const-string v0, "QuickSettings"

    const-string v1, "OplusQSRootViewComponent"

    const-string v2, "collapseQSPanelWithoutAnimate"

    const/4 v3, 0x0

    const/16 v4, 0x8

    invoke-static {v0, v1, v2, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v2, 0x0

    if-eqz p2, :cond_31

    iput-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getRawFraction()F

    move-result p2

    cmpg-float p2, p2, v2

    if-nez p2, :cond_31

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isFractionAnimationRunning()Z

    move-result p2

    if-nez p2, :cond_31

    const-string p2, "collapseQSPanelWithoutAnimate block invoke"

    invoke-static {v0, v1, p2, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    if-eqz p2, :cond_2f

    invoke-interface {p2}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_2f
    iput-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    :cond_31
    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    const/4 v5, 0x0

    if-eqz p2, :cond_39

    invoke-virtual {p0, v5}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStopped$1(Z)V

    :cond_39
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result p2

    if-eqz p2, :cond_47

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isFractionAnimationRunning()Z

    move-result p2

    if-eqz p2, :cond_50

    :cond_47
    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-nez p2, :cond_50

    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    if-nez p2, :cond_50

    goto :goto_76

    :cond_50
    if-nez p1, :cond_76

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    if-eqz p1, :cond_59

    invoke-interface {p1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    :cond_59
    iput-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->collapsedEndBlock:Lkotlin/jvm/functions/Function0;

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    iget p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-boolean p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    const-string v2, " expandedFraction="

    const-string v5, " isClosing="

    const-string v6, "collapseQSPanelWithoutAnimate fail!isTracking="

    invoke-static {v6, p1, v2, p2, v5}, Lcom/android/systemui/shade/NotificationPanelViewController$$ExternalSyntheticOutline0;->m(Ljava/lang/String;ZLjava/lang/String;FLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    return-void

    :cond_76
    :goto_76
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hideCouiPopup()Z

    invoke-virtual {p0, v5}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onCollapseQSPanelStart$1(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cancelAnimator()V

    invoke-virtual {p0, v2, v2}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updateMoveExpandHeight(FF)V

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p2, v5}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->skipToEnd(Z)V

    if-eqz p1, :cond_8c

    invoke-virtual {p0, v5}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStopped$1(Z)V

    :cond_8c
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->onQsClosingBegin()V

    return-void
.end method

.method public createSpringTransition(Ljava/lang/String;)[Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;
    .registers 4

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const v0, -0x70fcf12c

    const/4 v1, 0x0

    if-eq p0, v0, :cond_27

    const v0, -0x6556ded9

    if-eq p0, v0, :cond_1e

    const v0, -0x65569e03

    if-eq p0, v0, :cond_15

    goto :goto_2f

    :cond_15
    const-string p0, "SCENE_EDIT"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    goto :goto_2f

    :cond_1e
    const-string p0, "SCENE_DRAG"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    goto :goto_32

    :cond_27
    const-string p0, "SCENE_ADDING"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    :cond_2f
    :goto_2f
    new-array p0, v1, [Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    return-object p0

    :cond_32
    :goto_32
    sget-object p0, Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher;->Companion:Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher$Companion;

    const-string/jumbo p1, "remove_icon_scale_transition"

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher$Companion;->createTransition(Ljava/lang/String;)Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    move-result-object p1

    const-string/jumbo v0, "remove_icon_alpha_transition"

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher$Companion;->createTransition(Ljava/lang/String;)Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    move-result-object p0

    filled-new-array {p1, p0}, [Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt__CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    new-array p1, v1, [Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    invoke-interface {p0, p1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    return-object p0
.end method

.method public final disable(IIIZ)V
    .registers 6

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getDisplayId()I

    move-result p2

    if-eq p1, p2, :cond_b

    goto :goto_49

    :cond_b
    const/4 p1, 0x1

    and-int/lit8 p2, p3, 0x1

    const/4 p3, 0x0

    if-eqz p2, :cond_12

    goto :goto_13

    :cond_12
    move p1, p3

    :goto_13
    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsDisabled:Z

    if-eq p1, p2, :cond_49

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsDisabled:Z

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 p4, 0x4

    if-eqz p1, :cond_20

    move v0, p4

    goto :goto_21

    :cond_20
    move v0, p3

    :goto_21
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-nez p2, :cond_2a

    move-object p2, v0

    :cond_2a
    iget-boolean p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsDisabled:Z

    if-eqz p0, :cond_2f

    move p3, p4

    :cond_2f
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->setVisibility(I)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "disable qsDisabled="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x8

    const-string p2, "QuickSettings"

    const-string p3, "OplusQSRootViewComponent"

    invoke-static {p2, p3, p0, v0, p1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    :cond_49
    :goto_49
    return-void
.end method

.method public final doTileZoneScale(ZZ)V
    .registers 16

    const-string v1, ", withAnimation: "

    const-string v4, " isLowGaussianLevel="

    const-string v5, "doTileZoneScale toShow: "

    invoke-static {v5, v1, v4, p1, p2}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isLowGaussianLevel:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v5, 0x8

    const-string v6, "QuickSettings"

    const-string v7, "OplusQSRootViewComponent"

    const/4 v8, 0x0

    invoke-static {v6, v7, v1, v8, v5}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    sget-object v1, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v1}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    iget-object v5, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->isLayoutRtl()Z

    move-result v5

    iget-object v6, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->quickEntrance:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v7, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-eqz v1, :cond_f7

    if-nez v10, :cond_3e

    move-object v1, v8

    goto :goto_3f

    :cond_3e
    move-object v1, v10

    :goto_3f
    if-eqz v5, :cond_43

    move v11, v9

    goto :goto_4d

    :cond_43
    if-nez v10, :cond_47

    move-object v11, v8

    goto :goto_48

    :cond_47
    move-object v11, v10

    :goto_48
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getWidth()I

    move-result v11

    int-to-float v11, v11

    :goto_4d
    invoke-virtual {v1, v11}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v10, :cond_54

    move-object v1, v8

    goto :goto_55

    :cond_54
    move-object v1, v10

    :goto_55
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->setPivotY(F)V

    if-nez v7, :cond_5c

    move-object v1, v8

    goto :goto_5d

    :cond_5c
    move-object v1, v7

    :goto_5d
    if-eqz v5, :cond_6a

    if-nez v7, :cond_63

    move-object v11, v8

    goto :goto_64

    :cond_63
    move-object v11, v7

    :goto_64
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getWidth()I

    move-result v11

    int-to-float v11, v11

    goto :goto_6b

    :cond_6a
    move v11, v9

    :goto_6b
    invoke-virtual {v1, v11}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v7, :cond_72

    move-object v1, v8

    goto :goto_73

    :cond_72
    move-object v1, v7

    :goto_73
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->setPivotY(F)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesLandLeftContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v1, :cond_7c

    move-object v11, v8

    goto :goto_7d

    :cond_7c
    move-object v11, v1

    :goto_7d
    if-eqz v5, :cond_81

    move v12, v9

    goto :goto_8b

    :cond_81
    if-nez v1, :cond_85

    move-object v12, v8

    goto :goto_86

    :cond_85
    move-object v12, v1

    :goto_86
    invoke-virtual {v12}, Landroid/view/ViewGroup;->getWidth()I

    move-result v12

    int-to-float v12, v12

    :goto_8b
    invoke-virtual {v11, v12}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v1, :cond_91

    move-object v1, v8

    :cond_91
    if-nez v10, :cond_95

    move-object v11, v8

    goto :goto_96

    :cond_95
    move-object v11, v10

    :goto_96
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11

    int-to-float v11, v11

    neg-float v11, v11

    invoke-virtual {v1, v11}, Landroid/view/ViewGroup;->setPivotY(F)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v1, :cond_a5

    move-object v11, v8

    goto :goto_a6

    :cond_a5
    move-object v11, v1

    :goto_a6
    if-eqz v5, :cond_b1

    if-nez v1, :cond_ab

    move-object v1, v8

    :cond_ab
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    int-to-float v1, v1

    goto :goto_b2

    :cond_b1
    move v1, v9

    :goto_b2
    invoke-virtual {v11, v1}, Landroid/view/ViewGroup;->setPivotX(F)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v1, :cond_ba

    move-object v1, v8

    :cond_ba
    if-nez v7, :cond_be

    move-object v11, v8

    goto :goto_bf

    :cond_be
    move-object v11, v7

    :goto_bf
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11

    int-to-float v11, v11

    neg-float v11, v11

    invoke-virtual {v1, v11}, Landroid/view/ViewGroup;->setPivotY(F)V

    if-nez v6, :cond_cc

    move-object v1, v8

    goto :goto_cd

    :cond_cc
    move-object v1, v6

    :goto_cd
    if-eqz v5, :cond_d9

    if-nez v10, :cond_d2

    move-object v10, v8

    :cond_d2
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    int-to-float v5, v5

    neg-float v5, v5

    goto :goto_ec

    :cond_d9
    if-nez v6, :cond_dd

    move-object v5, v8

    goto :goto_de

    :cond_dd
    move-object v5, v6

    :goto_de
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    int-to-float v5, v5

    if-nez v10, :cond_e6

    move-object v10, v8

    :cond_e6
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getWidth()I

    move-result v10

    int-to-float v10, v10

    add-float/2addr v5, v10

    :goto_ec
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v6, :cond_f2

    move-object v6, v8

    :cond_f2
    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->setPivotY(F)V

    goto/16 :goto_199

    :cond_f7
    if-nez v10, :cond_fb

    move-object v1, v8

    goto :goto_fc

    :cond_fb
    move-object v1, v10

    :goto_fc
    if-nez v10, :cond_100

    move-object v5, v8

    goto :goto_101

    :cond_100
    move-object v5, v10

    :goto_101
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v10, :cond_10f

    move-object v1, v8

    goto :goto_110

    :cond_10f
    move-object v1, v10

    :goto_110
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->setPivotY(F)V

    if-nez v7, :cond_117

    move-object v1, v8

    goto :goto_118

    :cond_117
    move-object v1, v7

    :goto_118
    if-nez v7, :cond_11c

    move-object v5, v8

    goto :goto_11d

    :cond_11c
    move-object v5, v7

    :goto_11d
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v7, :cond_12b

    move-object v1, v8

    goto :goto_12c

    :cond_12b
    move-object v1, v7

    :goto_12c
    iget-object v5, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v5}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC4Height()I

    move-result v5

    neg-int v5, v5

    if-nez v10, :cond_13b

    move-object v11, v8

    goto :goto_13c

    :cond_13b
    move-object v11, v10

    :goto_13c
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getHeight()I

    move-result v11

    sub-int/2addr v5, v11

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setPivotY(F)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v1, :cond_14b

    move-object v5, v8

    goto :goto_14c

    :cond_14b
    move-object v5, v1

    :goto_14c
    if-nez v1, :cond_14f

    move-object v1, v8

    :cond_14f
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->setPivotX(F)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v1, :cond_15e

    move-object v1, v8

    :cond_15e
    iget-object v5, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v5}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v5

    invoke-virtual {v5}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC4Height()I

    move-result v5

    neg-int v5, v5

    if-nez v10, :cond_16c

    move-object v10, v8

    :cond_16c
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getHeight()I

    move-result v10

    sub-int/2addr v5, v10

    if-nez v7, :cond_175

    move-object v10, v8

    goto :goto_176

    :cond_175
    move-object v10, v7

    :goto_176
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getHeight()I

    move-result v10

    sub-int/2addr v5, v10

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setPivotY(F)V

    if-nez v6, :cond_183

    move-object v1, v8

    goto :goto_184

    :cond_183
    move-object v1, v6

    :goto_184
    if-nez v6, :cond_188

    move-object v5, v8

    goto :goto_189

    :cond_188
    move-object v5, v6

    :goto_189
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->setPivotX(F)V

    if-nez v6, :cond_196

    move-object v6, v8

    :cond_196
    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->setPivotY(F)V

    :goto_199
    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    if-eqz v4, :cond_1af

    if-nez v7, :cond_1a0

    goto :goto_1a1

    :cond_1a0
    move-object v8, v7

    :goto_1a1
    new-instance v4, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda5;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object p0, v4, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda5;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v1, v8, p1, p2, v4}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->animateToWithProxyLogicForLow(Landroid/view/View;ZZLkotlin/jvm/functions/Function3;)V

    return-void

    :cond_1af
    if-nez v7, :cond_1b2

    goto :goto_1b3

    :cond_1b2
    move-object v8, v7

    :goto_1b3
    new-instance v4, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object p0, v4, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda6;->f$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    new-instance v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda7;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda7;->f$0:Z

    const v6, 0x3f666666    # 0.9f

    iput v6, v5, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$$ExternalSyntheticLambda7;->f$1:F

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    move-object v0, v1

    move-object v1, v8

    const/4 v8, 0x0

    const/16 v9, 0x100

    const v7, 0x3e99999a    # 0.3f

    move v2, p1

    move v3, p2

    invoke-static/range {v0 .. v9}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->animateToWithProxyLogic$default(Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;Landroid/view/View;ZZLkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;FFLcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent$$ExternalSyntheticLambda9;I)V

    return-void
.end method

.method public final dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 10

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getAlpha()F

    move-result v0

    iget-object v1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getTransitionAlpha()F

    move-result v1

    iget-object v2, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v2, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getScaleX()F

    move-result v2

    iget-object v3, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v3, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getTranslationX()F

    move-result v3

    const-string v4, ", transitionAlpha: "

    const-string v5, " scale: "

    const-string v6, "OplusQSRootViewComponent panelView alpha: "

    invoke-static {v6, v0, v4, v1, v5}, Landroidx/compose/animation/core/MonoSpline$$ExternalSyntheticOutline0;->m(Ljava/lang/String;FLjava/lang/String;FLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, " translationX: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getRootView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/Region;

    const/4 v2, 0x0

    if-eqz v1, :cond_5c

    check-cast v0, Landroid/graphics/Region;

    goto :goto_5d

    :cond_5c
    move-object v0, v2

    :goto_5d
    if-eqz v0, :cond_64

    invoke-virtual {v0}, Landroid/graphics/Region;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    goto :goto_65

    :cond_64
    move-object v0, v2

    :goto_65
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "OplusQSRootViewComponent panelView exclusionRegion: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isGfxStart:Z

    const-string v1, "OplusQSRootViewComponent panelView isGfxStart: "

    invoke-static {p1, v1, v0}, Lcom/android/keyguard/OplusLockIconView$$ExternalSyntheticOutline0;->m(Ljava/io/PrintWriter;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelExpandFractionListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;->getHasExclusionDone()Z

    move-result v0

    const-string v1, "OplusQSRootViewComponent hasExclusionDone: "

    invoke-static {p1, v1, v0}, Lcom/android/keyguard/OplusLockIconView$$ExternalSyntheticOutline0;->m(Ljava/io/PrintWriter;Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v0, :cond_8d

    goto :goto_8e

    :cond_8d
    move-object v2, v0

    :goto_8e
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result v0

    const-string v1, "OplusQSRootViewComponent bottomArea translationX: "

    invoke-static {v1, v0, p1}, Lcom/android/systemui/biometrics/BiometricMessageDeferral$$ExternalSyntheticOutline0;->m(Ljava/lang/String;FLjava/io/PrintWriter;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0, p1, p2}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_a2

    :cond_b2
    return-void
.end method

.method public enterAddingMode(ZZLandroid/os/Bundle;)Z
    .registers 9

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    const-string v1, "QuickSettings"

    if-eqz v0, :cond_31

    invoke-static {v1}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    iget-boolean v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    const-string v3, "[enterAddingMode]("

    const-string v4, ", "

    invoke-static {v3, v4, v4, p1, p2}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "), isEditMode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", isAddingMode="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "OplusQSRootViewComponent-->"

    const-string v4, "SystemUi--QuickSettings"

    invoke-static {v0, v4, v3, v2}, Lcom/android/systemui/application/impl/SystemUIApplicationImpl$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;Z)V

    :cond_31
    const/4 v0, 0x0

    const/16 v2, 0x8

    const-string v3, "OplusQSRootViewComponent"

    const-string v4, "exitDropMode"

    invoke-static {v1, v3, v4, v0, v2}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPersonalComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->stopDrag()V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->stopDrag()V

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    if-eqz v0, :cond_75

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    if-nez v0, :cond_75

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    if-eqz p2, :cond_58

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->enterAddingMode()V

    goto :goto_5b

    :cond_58
    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->skipToEnd()V

    :goto_5b
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updatePanelWhenAddingModeChange()V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_64
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_74

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v1, p1, p2, p3}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onEnterAddingMode(ZZLandroid/os/Bundle;)V

    goto :goto_64

    :cond_74
    return v0

    :cond_75
    const/4 p0, 0x0

    return p0
.end method

.method public final enterDragDisableMode()V
    .registers 3

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "[enterDragDisableMode] true"

    const-string v1, "OplusQSRootViewComponent-->"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUi--QuickSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onEnterDragDisableMode()V

    goto :goto_21

    :cond_31
    return-void
.end method

.method public enterDragMode(ZLandroid/os/Bundle;)Z
    .registers 5

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_2f

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[enterDragMode] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OplusQSRootViewComponent-->"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUi--QuickSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2f
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_35
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0, p1, p2}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onEnterDragMode(ZLandroid/os/Bundle;)V

    goto :goto_35

    :cond_45
    const/4 p0, 0x1

    return p0
.end method

.method public final enterEditMode(Z)V
    .registers 7

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    const-string v1, "enterEditMode withAnimation="

    const-string v2, ", oldEditMode="

    invoke-static {v1, v2, p1, v0}, Lcom/android/compose/nestedscroll/PriorityNestedScrollConnection$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    if-nez v0, :cond_7d

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    if-eqz v1, :cond_21

    iput-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    :cond_21
    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    if-eqz p1, :cond_29

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->enterEditMode()V

    goto :goto_2c

    :cond_29
    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->skipToEnd()V

    :goto_2c
    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    iget-boolean v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->setEditMode(Z)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_39
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v2, p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onEnterEditMode(Z)V

    goto :goto_39

    :cond_49
    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v4}, Landroid/view/ViewGroup;->setLayerType(ILandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {p1, v1}, Lcom/android/systemui/animation/view/LaunchableFrameLayout;->setVisibility(I)V

    const-string p1, "enterEditMode"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updateResource(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updateStatusBarTopMargin()V

    sget-object p1, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->Companion:Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;

    invoke-virtual {p1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;->getInstance()Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setStarted(Z)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    invoke-interface {p1, v1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateEditMode(Z)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->startRebound()V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->updatePivotXY(Z)V

    :cond_7d
    return-void
.end method

.method public final exitAddingMode(Z)Z
    .registers 7

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_23

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_23

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    const-string v2, "), isEditMode="

    const-string v3, ", isAddingMode="

    const-string v4, "[exitAddingMode] ("

    invoke-static {v4, v2, v3, p1, v0}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "OplusQSRootViewComponent-->"

    const-string v3, "SystemUi--QuickSettings"

    invoke-static {v2, v3, v0, v1}, Lcom/android/systemui/application/impl/SystemUIApplicationImpl$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;Z)V

    :cond_23
    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_54

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    if-eqz v0, :cond_54

    iput-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    if-eqz p1, :cond_36

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->exitAddingMode()V

    goto :goto_39

    :cond_36
    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->skipToEnd()V

    :goto_39
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updatePanelWhenAddingModeChange()V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_42
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0, p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onExitAddingMode(Z)V

    goto :goto_42

    :cond_52
    const/4 p0, 0x1

    return p0

    :cond_54
    return v1
.end method

.method public final exitDragDisableMode()V
    .registers 3

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "[exitDragDisableMode] true"

    const-string v1, "OplusQSRootViewComponent-->"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUi--QuickSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onExitDragDisableMode()V

    goto :goto_21

    :cond_31
    return-void
.end method

.method public final exitDragMode()V
    .registers 3

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "[exitDragMode] true"

    const-string v1, "OplusQSRootViewComponent-->"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SystemUi--QuickSettings"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_21
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onExitDragMode()V

    goto :goto_21

    :cond_31
    return-void
.end method

.method public final exitEditMode(Z)Z
    .registers 9

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;->getDragAnimationStateFlow()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    const-string v2, ", oldEditMode="

    const-string v3, ", dragHelper.dragAnimationStateFlow.value="

    const-string v4, "exitEditMode withAnimation="

    invoke-static {v4, v2, v3, p1, v0}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuickSettings"

    const-string v2, "OplusQSRootViewComponent"

    const/4 v3, 0x0

    const/16 v4, 0x8

    invoke-static {v1, v2, v0, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const-string v0, "exitDropMode"

    invoke-static {v1, v2, v0, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPersonalComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->stopDrag()V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->stopDrag()V

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitAddingMode(Z)Z

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    const/4 v5, 0x0

    if-eqz v0, :cond_7d

    iput-boolean v5, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    new-instance v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$exitEditMode$1;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$exitEditMode$1;->$withAnimation:Z

    iput-object p0, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$exitEditMode$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;->getDragAnimationStateFlow()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v6, Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/DragAnimationState$Idle;->INSTANCE:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/DragAnimationState$Idle;

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    if-nez p1, :cond_76

    :cond_62
    const-string v0, "exitEditMode DragAnimationState = Idle, withAnimation="

    const-string v6, ", run dragAnimationRunnable directly."

    invoke-static {v0, v6, p1}, Lcom/android/keyguard/OplusLockIconView$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    if-eqz p1, :cond_74

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_74
    iput-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditRunnableAfterDragAnim:Ljava/lang/Runnable;

    :cond_76
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0, v5}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->updatePivotXY(Z)V

    const/4 p0, 0x1

    return p0

    :cond_7d
    return v5
.end method

.method public final expandQSPanel(Z)V
    .registers 7

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    const-string v4, "[expandQSPanel]"

    invoke-static {v2, v3, v4, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    if-nez p1, :cond_13

    const-string p1, "expandQSPanel"

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->reset(Ljava/lang/String;)V

    :cond_13
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cancelAnimator()V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bringToFront$1()V

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->flingQS(FZ)V

    return-void
.end method

.method public final expandQSPanelWithoutAnimate(Z)V
    .registers 7

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    const-string v4, "[expandQSPanelWithoutAnimate]"

    invoke-static {v2, v3, v4, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    if-nez p1, :cond_13

    const-string p1, "expandQSPanelWithoutAnimate"

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->reset(Ljava/lang/String;)V

    :cond_13
    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cancelAnimator()V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bringToFront$1()V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getMaxPanelHeight()I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updateMoveExpandHeight(FF)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->skipToEnd(Z)V

    return-void
.end method

.method public final flingQS(FZ)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->yVelocity:F

    iget v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->curRawFraction:F

    const-string v5, ", vel: "

    const-string v6, " yVelocity="

    const-string v7, "fling qs, expand: "

    invoke-static {v7, v2, v5, v1, v6}, Lcom/android/systemui/shade/NotificationPanelViewController$$ExternalSyntheticOutline0;->m(Ljava/lang/String;ZLjava/lang/String;FLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v3, " curRawFraction="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "QuickSettings"

    const-string v5, "OplusQSRootViewComponent"

    const/4 v6, 0x0

    const/16 v7, 0x8

    invoke-static {v4, v5, v3, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->yVelocity:F

    const/4 v8, 0x0

    cmpg-float v3, v3, v8

    if-nez v3, :cond_3c

    iget v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->curRawFraction:F

    cmpg-float v3, v3, v8

    if-nez v3, :cond_3c

    iput v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->yVelocity:F

    :cond_3c
    if-eqz v2, :cond_41

    invoke-direct {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getMaxPanelHeight()I

    :cond_41
    const/4 v3, 0x1

    if-eqz v2, :cond_47

    invoke-virtual {v0, v3}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updatePanelExpanded(Z)V

    :cond_47
    const/4 v9, 0x0

    if-nez v2, :cond_78

    cmpl-float v1, v1, v8

    if-lez v1, :cond_78

    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getRawFraction()F

    move-result v1

    cmpl-float v1, v1, v8

    if-lez v1, :cond_78

    const-string v1, "gfxSceneBegin(), flingQS SCENE_QS_CLOSE"

    invoke-static {v4, v5, v1, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v10

    const-wide/16 v15, 0x4

    const/16 v17, 0x1

    const/16 v11, 0x9

    const-string v12, "QS_CLOSE"

    const-wide/16 v13, 0x0

    invoke-static/range {v10 .. v17}, Lcom/android/systemui/util/JankUtils;->gfxSceneBegin(Landroid/content/Context;ILjava/lang/String;JJZ)V

    iput-boolean v9, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hasSceneQSCloseEnd:Z

    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->oplusGcSupressionExt:Loplus/util/IOplusGcSupressionExt;

    const/4 v8, 0x3

    const/16 v10, 0xbb8

    invoke-interface {v1, v8, v10}, Loplus/util/IOplusGcSupressionExt;->callGcSupression(II)V

    :cond_78
    iget-object v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget v8, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->yVelocity:F

    invoke-virtual {v1, v8, v2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->onFling(FZ)V

    if-eqz v2, :cond_9d

    iget-boolean v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-eqz v1, :cond_9d

    iget-boolean v1, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hasSceneQSCloseEnd:Z

    if-nez v1, :cond_9d

    const-string v1, "gfxSceneEnd(), flingQS blocking SCENE_QS_CLOSE"

    invoke-static {v4, v5, v1, v6, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    const/16 v4, 0x9

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/systemui/util/JankUtils;->gfxSceneEnd(Landroid/content/Context;[I)V

    iput-boolean v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hasSceneQSCloseEnd:Z

    :cond_9d
    if-nez v2, :cond_a6

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v1

    if-nez v1, :cond_a6

    move v9, v3

    :cond_a6
    invoke-direct {v0, v9}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setClosing(Z)V

    if-nez v2, :cond_b3

    invoke-virtual {v0, v3}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onCollapseQSPanelStart$1(Z)V

    iget-object v0, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->onQsClosingBegin()V

    :cond_b3
    return-void
.end method

.method public final flingToScenario(Z)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->flingToScenario(Ljava/lang/Boolean;)V

    return-void
.end method

.method public final forceSyncBlurFraction(F)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->forceSyncBlurFraction(F)V

    return-void
.end method

.method public final getAreaTop()I
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getAHeight()I

    move-result p0

    return p0
.end method

.method public final getBlurFraction()F
    .registers 3

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_d

    const/4 p0, 0x0

    return p0

    :cond_d
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->getBlurFraction()F

    move-result p0

    return p0
.end method

.method public final getCellAreaProvider()Lcom/oplus/systemui/plugins/qs/CellAreaProvider;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    return-object p0
.end method

.method public final getExtraAnimationViews()Lkotlin/Triple;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Triple<",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isLargeScreen()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v6, :cond_33

    move-object v6, v5

    :cond_33
    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v6

    instance-of v7, v6, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    if-eqz v7, :cond_3e

    check-cast v6, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    goto :goto_3f

    :cond_3e
    move-object v6, v5

    :goto_3f
    if-eqz v6, :cond_46

    invoke-virtual {v6}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->findFirstAndLastVisibleChildren()Lkotlin/Triple;

    move-result-object v6

    goto :goto_47

    :cond_46
    move-object v6, v5

    :goto_47
    iget-object v7, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v4, :cond_66

    if-eqz v3, :cond_4e

    goto :goto_66

    :cond_4e
    if-nez v7, :cond_51

    move-object v7, v5

    :cond_51
    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    instance-of v7, v3, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    if-eqz v7, :cond_5c

    check-cast v3, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    goto :goto_5d

    :cond_5c
    move-object v3, v5

    :goto_5d
    if-eqz v3, :cond_64

    invoke-virtual {v3}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->findVisibleAndCurrentPageChildren()Lkotlin/Triple;

    move-result-object v3

    goto :goto_7b

    :cond_64
    move-object v3, v5

    goto :goto_7b

    :cond_66
    :goto_66
    if-nez v7, :cond_69

    move-object v7, v5

    :cond_69
    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v3

    instance-of v7, v3, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    if-eqz v7, :cond_74

    check-cast v3, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    goto :goto_75

    :cond_74
    move-object v3, v5

    :goto_75
    if-eqz v3, :cond_64

    invoke-virtual {v3}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->findFirstAndLastVisibleChildren()Lkotlin/Triple;

    move-result-object v3

    :goto_7b
    iget-object v7, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->quickEntrance:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v4, :cond_104

    if-eqz v3, :cond_94

    invoke-virtual {v3}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_94

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt___CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_94

    :goto_91
    check-cast v4, Ljava/util/Collection;

    goto :goto_99

    :cond_94
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_91

    :goto_99
    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz v3, :cond_b1

    invoke-virtual {v3}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_b1

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt___CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_b1

    :goto_ae
    check-cast v4, Ljava/util/Collection;

    goto :goto_b6

    :cond_b1
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_ae

    :goto_b6
    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v4, :cond_be

    move-object v4, v5

    :cond_be
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v6, :cond_d6

    invoke-virtual {v6}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_d6

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt___CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_d6

    :goto_d3
    check-cast v4, Ljava/util/Collection;

    goto :goto_db

    :cond_d6
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_d3

    :goto_db
    invoke-interface {v1, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz v3, :cond_f3

    invoke-virtual {v3}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_f3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt___CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_f3

    :goto_f0
    check-cast v3, Ljava/util/Collection;

    goto :goto_f8

    :cond_f3
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    goto :goto_f0

    :goto_f8
    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-nez v7, :cond_ff

    move-object v3, v5

    goto :goto_100

    :cond_ff
    move-object v3, v7

    :goto_100
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_156

    :cond_104
    if-eqz v3, :cond_119

    invoke-virtual {v3}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_119

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt___CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_119

    :goto_116
    check-cast v4, Ljava/util/Collection;

    goto :goto_11e

    :cond_119
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    goto :goto_116

    :goto_11e
    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz v3, :cond_136

    invoke-virtual {v3}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_136

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt___CollectionsKt;->filterNotNull(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_136

    :goto_133
    check-cast v3, Ljava/util/Collection;

    goto :goto_13b

    :cond_136
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    goto :goto_133

    :goto_13b
    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v3, :cond_143

    move-object v3, v5

    :cond_143
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v7, :cond_14a

    move-object v3, v5

    goto :goto_14b

    :cond_14a
    move-object v3, v7

    :goto_14b
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsStatusBar:Landroid/view/View;

    if-nez v3, :cond_153

    move-object v3, v5

    :cond_153
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_156
    const/4 v3, 0x3

    new-array v3, v3, [Landroid/view/View;

    if-nez v7, :cond_15c

    move-object v7, v5

    :cond_15c
    const/4 v4, 0x0

    aput-object v7, v3, v4

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v4, :cond_164

    move-object v4, v5

    :cond_164
    const/4 v6, 0x1

    aput-object v4, v3, v6

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsStatusBar:Landroid/view/View;

    if-nez p0, :cond_16c

    goto :goto_16d

    :cond_16c
    move-object v5, p0

    :goto_16d
    const/4 p0, 0x2

    aput-object v5, v3, p0

    invoke-static {v3}, Lkotlin/collections/CollectionsKt__CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    new-instance p0, Lkotlin/Triple;

    invoke-direct {p0, v0, v1, v2}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method public final getFakeLayout()Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;->getFakeLayout()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getQSContainers()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/view/ViewGroup;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v2, :cond_9

    move-object v2, v1

    :cond_9
    if-eqz v2, :cond_c

    goto :goto_d

    :cond_c
    move-object v2, v1

    :goto_d
    const/4 v3, 0x0

    aput-object v2, v0, v3

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesLandLeftContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez p0, :cond_15

    move-object p0, v1

    :cond_15
    if-eqz p0, :cond_18

    move-object v1, p0

    :cond_18
    const/4 p0, 0x1

    aput-object v1, v0, p0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt__CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getQSPageViewArea()Landroid/graphics/Rect;
    .registers 6

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v1, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_36

    new-instance v2, Landroid/graphics/Rect;

    if-nez v1, :cond_14

    move-object v3, v0

    goto :goto_15

    :cond_14
    move-object v3, v1

    :goto_15
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getLeft()I

    move-result v3

    if-nez v1, :cond_1d

    move-object v4, v0

    goto :goto_1e

    :cond_1d
    move-object v4, v1

    :goto_1e
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getTop()I

    move-result v4

    if-nez v1, :cond_25

    goto :goto_26

    :cond_25
    move-object v0, v1

    :goto_26
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getRight()I

    move-result v0

    iget-object p0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result p0

    invoke-direct {v2, v3, v4, v0, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v2

    :cond_36
    return-object v0
.end method

.method public final getQSScrollXHotZone()Lkotlin/Pair;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v1, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v2, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->getCurrentPage()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v1, :cond_52

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez p0, :cond_33

    const/4 p0, 0x0

    :cond_33
    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    new-instance v4, Landroid/graphics/Rect;

    aget v3, v1, v3

    const/4 v5, 0x1

    aget v6, v1, v5

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v7

    add-int/2addr v7, v3

    aget v1, v1, v5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    add-int/2addr p0, v1

    invoke-direct {v4, v3, v6, v7, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_52
    invoke-static {v0}, Lkotlin/collections/CollectionsKt__CollectionsJVMKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p0

    return-object p0
.end method

.method public final getQsPanelAnimatorManager()Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    return-object p0
.end method

.method public final getStatusBarContainer()Landroid/view/ViewGroup;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    return-object p0
.end method

.method public final hideCouiPopup()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsQuickEntranceComponent:Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/quickentrance/OplusQSQuickEntranceComponent;->hideCouiPopup()Z

    move-result p0

    return p0
.end method

.method public final isBlurFractionAnimationRunning()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isBlurFractionAnimationRunning()Z

    move-result p0

    return p0
.end method

.method public final isFractionAnimationRunning()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isFractionAnimationRunning()Z

    move-result p0

    return p0
.end method

.method public final isFullyCollapsed()Z
    .registers 2

    iget p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    if-nez p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public final isFullyExpanded()Z
    .registers 2

    iget p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float p0, p0, v0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public final isInViewpagerArea(Landroid/graphics/PointF;)Z
    .registers 8

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->viewpagerRect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v2, :cond_9

    move-object v3, v1

    goto :goto_a

    :cond_9
    move-object v3, v2

    :goto_a
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getLeft()I

    move-result v3

    if-nez v2, :cond_12

    move-object v4, v1

    goto :goto_13

    :cond_12
    move-object v4, v2

    :goto_13
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getTop()I

    move-result v4

    if-nez v2, :cond_1b

    move-object v5, v1

    goto :goto_1c

    :cond_1b
    move-object v5, v2

    :goto_1c
    invoke-virtual {v5}, Landroid/view/ViewGroup;->getRight()I

    move-result v5

    if-nez v2, :cond_23

    goto :goto_24

    :cond_23
    move-object v1, v2

    :goto_24
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getBottom()I

    move-result v1

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->viewpagerRect:Landroid/graphics/Rect;

    iget v0, p1, Landroid/graphics/PointF;->x:F

    float-to-int v0, v0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    float-to-int p1, p1

    invoke-virtual {p0, v0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0
.end method

.method public final isQsAnimationRunning()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->isFractionAnimationRunning()Z

    move-result p0

    return p0
.end method

.method public final longClickBlock()Z
    .registers 3

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_37

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->getSuperPowerSaveMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->isKeyguardShowing()Z

    move-result v0

    if-nez v0, :cond_37

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyExpanded()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsMoreButtonPopupWindowController:Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/quickentrance/popupwindow/OplusQSMoreButtonPopupWindowController;->showEdit$1()V

    const/4 p0, 0x1

    return p0

    :cond_37
    const/4 p0, 0x0

    return p0
.end method

.method public final onCollapseQSPanelStart$1(Z)V
    .registers 5

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "[onCollapseQSPanel] "

    const-string v1, "OplusQSRootViewComponent-->"

    const-string v2, "SystemUi--QuickSettings"

    invoke-static {v0, v1, v2, p1}, Lcom/android/keyguard/OplusLockIconView$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_17
    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitAddingMode(Z)Z

    const/4 v0, 0x0

    if-nez p1, :cond_21

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->exitEditMode(Z)Z

    goto :goto_32

    :cond_21
    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->isAnyRunning()Z

    move-result v1

    if-eqz v1, :cond_32

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    if-nez v1, :cond_32

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;->skipToEnd()V

    :cond_32
    :goto_32
    sput-boolean v0, Lcom/oplusos/systemui/common/util/GlobalUtils;->panelClosedOnDown:Z

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0, p1}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->onCollapseQSPanelStart(Z)V

    goto :goto_3a

    :cond_4a
    return-void
.end method

.method public final onDestroy()V
    .registers 3

    sget-object v0, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr;->Companion:Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$Companion;

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$Companion;->getInstance()Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr;

    move-result-object v0

    sget-object v1, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$UafSceneEvent;->CONTROL_PANEL_SWITCH:Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$UafSceneEvent;

    invoke-virtual {v0, v1}, Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr;->releaseSysResource(Lcom/oplusos/systemui/common/sched/OplusSysUiSchedMgr$UafSceneEvent;)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-interface {v0}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->destroyComponent()V

    goto :goto_11

    :cond_21
    return-void
.end method

.method public final onSystemIconScaleChanged(F)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;->onSystemIconScaleChanged(F)V

    return-void
.end method

.method public final onTrackingStarted$1()V
    .registers 6

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    const-string/jumbo v4, "onTrackingStarted"

    invoke-static {v2, v3, v4, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updatePanelExpanded(Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget-object p0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    invoke-interface {v0, p0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->trackingStart(Landroid/view/View;)V

    return-void
.end method

.method public final onTrackingStopped$1(Z)V
    .registers 7

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    const-string/jumbo v4, "onTrackingStopped"

    invoke-static {v2, v3, v4, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updatePanelExpanded(Z)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isExpanded:Z

    iget-boolean v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    iget p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    invoke-interface {p1, v0, v1, v2, p0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateSeparateQSExpansion(FZZF)V

    return-void
.end method

.method public final onViewAttached()V
    .registers 6

    const/16 v0, 0x8

    const-string v1, "QuickSettings"

    const-string v2, "OplusQSRootViewComponent"

    const-string/jumbo v3, "onViewAttached"

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4, v0}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelExpandFractionListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->addExpandFractionCallback(Lcom/oplus/systemui/plugins/qs/animator/QSPanelExpandFraction$ExpandedFractionChangeListener;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsElementShowingChangeListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementShowingChangeListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->addElementVisibleChangeListener(Lcom/oplus/systemui/plugins/qs/animator/QSPanelExpandFraction$ElementVisibleChangeListener;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsElementEndListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementEndListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->addElementEndListener(Lcom/oplus/systemui/plugins/qs/animator/QSPanelExpandFraction$ElementEndListener;)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v2, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$onViewAttached$1;

    invoke-direct {v2, p0, v4}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$onViewAttached$1;-><init>(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, v2}, Lcom/oplus/systemui/plugins/qs/util/RepeatWhenAttachedKt;->repeatWhenAttached(Landroid/view/View;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function3;)Lkotlinx/coroutines/DisposableHandle;

    return-void
.end method

.method public final onViewDetached()V
    .registers 6

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    const-string/jumbo v4, "onViewDetached"

    invoke-static {v2, v3, v4, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStopped$1(Z)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelExpandFractionListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsPanelExpandFractionListener$1;

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->removeExpandFractionCallback(Lcom/oplus/systemui/plugins/qs/animator/QSPanelExpandFraction$ExpandedFractionChangeListener;)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {v1, v0}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->skipToEnd(Z)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsElementShowingChangeListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementShowingChangeListener$1;

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->removeElementVisibleChangeListener(Lcom/oplus/systemui/plugins/qs/animator/QSPanelExpandFraction$ElementVisibleChangeListener;)V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsElementEndListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$qsElementEndListener$1;

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->removeElementEndListener(Lcom/oplus/systemui/plugins/qs/animator/QSPanelExpandFraction$ElementEndListener;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updateMoveExpandHeight(FF)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cancelAnimator()V

    invoke-direct {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setListening(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->hideCouiPopup()Z

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellConfigUpdateListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellConfigUpdateListener$1;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->removeConfigUpdateListener(Lcom/oplus/systemui/plugins/qs/CellConfigUpdateListener;)V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->Companion:Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v0

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellCalculatorListener:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$cellCalculatorListener$1;

    invoke-virtual {v0, p0}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->removeCellCalculatorListener(Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellCalculatorListener;)V

    return-void
.end method

.method public final removePanelFractionChangeListener(Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$PanelFractionChangeListener;)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fractionChangeListeners:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final removeScenarioAnimatorCallback(Lcom/oplusos/systemui/common/scenario/QSScenarioAnimListener;)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->removeCallback(Lcom/oplusos/systemui/common/scenario/QSScenarioAnimListener;)V

    return-void
.end method

.method public final reset(Ljava/lang/String;)V
    .registers 6

    const-string v0, "[reset] reason="

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    invoke-static {v2, v3, p1, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsOtherTilesComponent:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSTilesComponent;->reset()V

    return-void
.end method

.method public final resetExtraFakeTranslationY(Z)Z
    .registers 4

    if-eqz p1, :cond_17

    sget-object p1, Lcom/oplus/systemui/plugins/qs/animator/AnimatorUtils;->INSTANCE:Lcom/oplus/systemui/plugins/qs/animator/AnimatorUtils;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/animator/AnimatorUtils;->getExtraFakeTranslationY()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_17

    invoke-virtual {p1, v1}, Lcom/oplus/systemui/plugins/qs/animator/AnimatorUtils;->setExtraFakeTranslationY(F)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;->setTempRawFraction(F)V

    const/4 p0, 0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method public final resetTouch()V
    .registers 5

    const/4 v0, -0x1

    iput v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->activePointerId:I

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {v0, v1, v1}, Landroid/graphics/PointF;->set(FF)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    invoke-virtual {p0, v1, v1}, Landroid/graphics/PointF;->set(FF)V

    const/4 p0, 0x0

    const/16 v0, 0x8

    const-string v1, "QuickSettings"

    const-string v2, "OplusQSRootViewComponent"

    const-string/jumbo v3, "resetTouch"

    invoke-static {v1, v2, v3, p0, v0}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    return-void
.end method

.method public final setClipToPaddingForScroll(Z)V
    .registers 4

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isLargeScreen()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez p0, :cond_23

    const/4 p0, 0x0

    :cond_23
    if-nez p1, :cond_2c

    if-nez v0, :cond_2c

    if-eqz v1, :cond_2a

    goto :goto_2c

    :cond_2a
    const/4 p1, 0x0

    goto :goto_2d

    :cond_2c
    :goto_2c
    const/4 p1, 0x1

    :goto_2d
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    return-void
.end method

.method public final setScenarioTouch(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isScenarioTouch:Z

    return-void
.end method

.method public final setTileZoneScaleInfo(FFFZ)V
    .registers 10

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesLandLeftContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v1, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    invoke-virtual {v2, p2}, Landroid/view/ViewGroup;->setScaleX(F)V

    if-nez v1, :cond_f

    move-object v2, v0

    goto :goto_10

    :cond_f
    move-object v2, v1

    :goto_10
    invoke-virtual {v2, p2}, Landroid/view/ViewGroup;->setScaleY(F)V

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v2, :cond_19

    move-object v3, v0

    goto :goto_1a

    :cond_19
    move-object v3, v2

    :goto_1a
    invoke-virtual {v3, p2}, Landroid/view/ViewGroup;->setScaleX(F)V

    if-nez v2, :cond_21

    move-object v3, v0

    goto :goto_22

    :cond_21
    move-object v3, v2

    :goto_22
    invoke-virtual {v3, p2}, Landroid/view/ViewGroup;->setScaleY(F)V

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v3, :cond_2b

    move-object v4, v0

    goto :goto_2c

    :cond_2b
    move-object v4, v3

    :goto_2c
    invoke-virtual {v4, p2}, Landroid/view/ViewGroup;->setScaleX(F)V

    if-nez v3, :cond_33

    move-object v4, v0

    goto :goto_34

    :cond_33
    move-object v4, v3

    :goto_34
    invoke-virtual {v4, p2}, Landroid/view/ViewGroup;->setScaleY(F)V

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v4, :cond_3c

    move-object v4, v0

    :cond_3c
    invoke-virtual {v4, p2}, Landroid/view/ViewGroup;->setScaleX(F)V

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v4, :cond_44

    move-object v4, v0

    :cond_44
    invoke-virtual {v4, p2}, Landroid/view/ViewGroup;->setScaleY(F)V

    if-eqz p4, :cond_77

    if-nez v1, :cond_4d

    move-object p2, v0

    goto :goto_4e

    :cond_4d
    move-object p2, v1

    :goto_4e
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setTransitionAlpha(F)V

    if-nez v2, :cond_55

    move-object p2, v0

    goto :goto_56

    :cond_55
    move-object p2, v2

    :goto_56
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setTransitionAlpha(F)V

    if-nez v3, :cond_5d

    move-object p2, v0

    goto :goto_5e

    :cond_5d
    move-object p2, v3

    :goto_5e
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setTransitionAlpha(F)V

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez p2, :cond_66

    move-object p2, v0

    :cond_66
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setTransitionAlpha(F)V

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->quickEntrance:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-nez p2, :cond_6e

    move-object p2, v0

    :cond_6e
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setTransitionAlpha(F)V

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->editTopController:Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;

    invoke-virtual {p2, p1}, Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;->updateTopViewAlpha(F)V

    goto :goto_7f

    :cond_77
    if-nez v3, :cond_7b

    move-object p2, v0

    goto :goto_7c

    :cond_7b
    move-object p2, v3

    :goto_7c
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->setTransitionAlpha(F)V

    :goto_7f
    const/high16 p1, -0x40800000    # -1.0f

    cmpl-float p1, p3, p1

    if-lez p1, :cond_c3

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    const/high16 p2, -0x3d900000    # -60.0f

    if-eqz p4, :cond_9b

    const/high16 p4, 0x3f800000    # 1.0f

    sub-float/2addr p4, p3

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC2Height()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    add-float/2addr p1, p2

    mul-float/2addr p1, p4

    goto :goto_a7

    :cond_9b
    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC2Height()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    add-float/2addr p1, p2

    mul-float/2addr p1, p3

    :goto_a7
    invoke-direct {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setPanelNegY(F)V

    if-nez v1, :cond_ad

    move-object v1, v0

    :cond_ad
    iget p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelNegY:F

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->setTranslationY(F)V

    if-nez v2, :cond_b5

    move-object v2, v0

    :cond_b5
    iget p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelNegY:F

    invoke-virtual {v2, p1}, Landroid/view/ViewGroup;->setTranslationY(F)V

    if-nez v3, :cond_bd

    goto :goto_be

    :cond_bd
    move-object v0, v3

    :goto_be
    iget p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelNegY:F

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->setTranslationY(F)V

    :cond_c3
    return-void
.end method

.method public final setTouchAndAnimationDisabled(Z)V
    .registers 6

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTouchDisabled:Z

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;->setTouchDisabled(Z)V

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTouchDisabled:Z

    const-string/jumbo v0, "setTouchAndAnimationDisabled "

    invoke-static {v0, p1}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSRootViewComponent"

    invoke-static {v2, v3, p1, v0, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTouchDisabled:Z

    if-eqz p1, :cond_32

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cancelAnimator()V

    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_2b

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStopped$1(Z)V

    :cond_2b
    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-eqz p1, :cond_32

    invoke-direct {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setClosing(Z)V

    :cond_32
    return-void
.end method

.method public final shouldExpand(FF)Z
    .registers 5

    .line 64
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFlingAnimationUtils()Lcom/oplus/systemui/plugins/qs/util/FlingAnimationUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/util/FlingAnimationUtils;->getMinVelocityPxPerSecond()F

    move-result v0

    cmpg-float p2, p2, v0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-gez p2, :cond_1c

    .line 65
    iget p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    const/high16 p1, 0x3f000000    # 0.5f

    cmpl-float p0, p0, p1

    if-lez p0, :cond_1b

    return v1

    :cond_1b
    return v0

    :cond_1c
    const/4 p0, 0x0

    cmpl-float p0, p1, p0

    if-lez p0, :cond_22

    return v1

    :cond_22
    return v0
.end method

.method public final shouldExpand(FFFZ)Z
    .registers 10

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, v1

    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p3, v0

    const-string v0, ", xDisplacement:"

    const-string v1, ", yDisplacement:"

    const-string/jumbo v2, "shouldExpand vel:"

    invoke-static {v2, p1, v0, p2, v1}, Landroidx/compose/animation/core/MonoSpline$$ExternalSyntheticOutline0;->m(Ljava/lang/String;FLjava/lang/String;FLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", isUp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    const-string v3, "QuickSettings"

    const-string v4, "OplusQSRootViewComponent"

    invoke-static {v3, v4, v0, v1, v2}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    if-eqz p4, :cond_33

    invoke-virtual {p0, p1, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->shouldExpand(FF)Z

    move-result p0

    return p0

    :cond_33
    const/4 p0, 0x0

    cmpg-float p1, p2, p0

    if-nez p1, :cond_3e

    cmpg-float p0, p3, p0

    if-nez p0, :cond_3e

    const/4 p0, 0x0

    return p0

    :cond_3e
    const/4 p0, 0x1

    return p0
.end method

.method public final startExpandMotion(Landroid/view/MotionEvent;IZ)V
    .registers 13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    iget-boolean v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelClosedOnDown:Z

    const-string v3, ", startTracking: "

    const-string v4, " isClosing: "

    const-string/jumbo v5, "startExpandMotion event: "

    invoke-static {v5, v0, v3, v4, p3}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " panelClosedOnDown: "

    invoke-static {v0, v1, v3, v2}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;ZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const-string v1, "QuickSettings"

    const-string v2, "OplusQSRootViewComponent"

    const/4 v3, 0x0

    const/16 v4, 0x8

    invoke-static {v1, v2, v0, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    if-eqz p3, :cond_2a

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0, p1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->gpuBoomForTouchEvent(Landroid/view/MotionEvent;)V

    :cond_2a
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v5, v0, Landroid/graphics/PointF;->y:F

    const/high16 v6, -0x40800000    # -1.0f

    cmpg-float v5, v5, v6

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-nez v5, :cond_3d

    iget v0, v0, Landroid/graphics/PointF;->x:F

    cmpg-float v0, v0, v6

    if-nez v0, :cond_3d

    goto :goto_43

    :cond_3d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_45

    :goto_43
    move v0, v7

    goto :goto_46

    :cond_45
    move v0, v8

    :goto_46
    iget-boolean v5, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    if-eqz v5, :cond_50

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v5

    if-eqz v5, :cond_b3

    :cond_50
    if-eqz v0, :cond_b3

    iget v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    iput v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->initialHeightOnTouch:F

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setPanelClosedOnDown(Z)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v5, 0x2

    if-ne v0, v5, :cond_7e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v0

    if-lez v0, :cond_7e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ne v0, v7, :cond_7e

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getHistoricalX(I)F

    move-result v0

    invoke-virtual {p1, v8}, Landroid/view/MotionEvent;->getHistoricalY(I)F

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_8b

    :cond_7e
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getRawX(I)F

    move-result v5

    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getRawY(I)F

    move-result p1

    invoke-virtual {v0, v5, p1}, Landroid/graphics/PointF;->set(FF)V

    :goto_8b
    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastPos:Landroid/graphics/PointF;

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->touchDownPoint:Landroid/graphics/PointF;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v0, p2}, Landroid/graphics/PointF;->set(FF)V

    iget p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->initialHeightOnTouch:F

    iget-boolean p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelClosedOnDown:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "initialOffsetOnTouch: "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ", panelClosedOnDown: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1, v3, v4}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    :cond_b3
    if-eqz p3, :cond_b8

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStarted$1()V

    :cond_b8
    return-void
.end method

.method public final startWaitingForExpandGesture()V
    .registers 6

    iget v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    const-string/jumbo v1, "startWaitingForExpandGesture return expandedFraction="

    invoke-static {v0, v1}, Landroidx/core/view/insets/Protection$$ExternalSyntheticOutline0;->m(FLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    const-string v3, "QuickSettings"

    const-string v4, "OplusQSRootViewComponent"

    invoke-static {v3, v4, v0, v1, v2}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->getUseMotionBlur()Z

    move-result v0

    iget v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    if-eqz v0, :cond_25

    const v0, 0x3e4ccccd    # 0.2f

    cmpg-float v0, v1, v0

    if-gtz v0, :cond_31

    goto :goto_2b

    :cond_25
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_31

    :goto_2b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expectingSynthesizedDown:Z

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->onTrackingStarted$1()V

    :cond_31
    return-void
.end method

.method public final syncBlurFractionFromExternal(F)Z
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->syncBlurFractionFromExternal(F)Z

    move-result p0

    return p0
.end method

.method public final tryStopGfx()V
    .registers 6

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isGfxStart:Z

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->restrainNavigationBarInvertColor(Z)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    invoke-interface {v0}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->stopWaitAction()V

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isQsPullTraceStart:Z

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x7

    filled-new-array {v2}, [I

    move-result-object v3

    invoke-static {v0, v3}, Lcom/android/systemui/util/JankUtils;->gfxSceneEnd(Landroid/content/Context;[I)V

    const-wide/16 v3, 0x8

    const-string v0, "QS PULL"

    invoke-static {v3, v4, v0, v2}, Landroid/os/Trace;->asyncTraceEnd(JLjava/lang/String;I)V

    iput-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isQsPullTraceStart:Z

    :cond_28
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->oplusGcSupressionExt:Loplus/util/IOplusGcSupressionExt;

    const/4 v2, 0x3

    invoke-interface {v0, v2}, Loplus/util/IOplusGcSupressionExt;->callGcDesupression(I)V

    iput-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isGfxStart:Z

    invoke-static {v1}, Lcom/oplusos/systemui/common/util/LogUtil;->setLogBufferDisabled(Z)V

    :cond_33
    return-void
.end method

.method public final updateMoveExpandHeight(FF)V
    .registers 6

    iput p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    invoke-direct {p0, p2}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setExpandedFraction(F)V

    iget p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastExpandedHeight:F

    iget p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    cmpl-float p1, p1, p2

    iget-object p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez p1, :cond_20

    const p1, 0x3a83126f    # 0.001f

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_1b

    goto :goto_1c

    :cond_1b
    move v2, v1

    :goto_1c
    invoke-interface {p2, v2}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->notifyStatusbarState(Z)V

    goto :goto_2a

    :cond_20
    const/4 p1, 0x0

    cmpl-float p1, v0, p1

    if-lez p1, :cond_26

    goto :goto_27

    :cond_26
    move v2, v1

    :goto_27
    invoke-interface {p2, v2}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->notifyStatusbarState(Z)V

    :goto_2a
    invoke-virtual {p0, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->updatePanelExpanded(Z)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->stub:Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;

    iget p2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedFraction:F

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isExpanded:Z

    iget-boolean v1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isTracking:Z

    iget v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    invoke-interface {p1, p2, v0, v1, v2}, Lcom/android/systemui/plugins/qs/OplusSeparateQSPlugin$IStub;->updateSeparateQSExpansion(FZZF)V

    iget p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expandedHeight:F

    iput p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->lastExpandedHeight:F

    return-void
.end method

.method public final updatePanelExpanded(Z)V
    .registers 4

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->expectingSynthesizedDown:Z

    if-nez v0, :cond_10

    if-eqz p1, :cond_e

    goto :goto_10

    :cond_e
    move p1, v1

    goto :goto_11

    :cond_10
    :goto_10
    const/4 p1, 0x1

    :goto_11
    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isExpanded:Z

    invoke-direct {p0, p1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setQsVisible(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyExpanded()Z

    move-result p1

    if-nez p1, :cond_22

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result p1

    if-eqz p1, :cond_29

    :cond_22
    iget-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isClosing:Z

    if-eqz p1, :cond_29

    invoke-direct {p0, v1}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->setClosing(Z)V

    :cond_29
    return-void
.end method

.method public final updatePanelWhenAddingModeChange()V
    .registers 6

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isAddingMode:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_75

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isSplitAdd()Z

    move-result v0

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getMinMargin()I

    move-result v2

    sget-object v3, Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;->INSTANCE:Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;->getAddSplitPanelMargin()I

    move-result v4

    sub-int/2addr v2, v4

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setTranslationX(F)V

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v4, 0x1

    if-ne v0, v4, :cond_50

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getTranslationX()F

    move-result v0

    neg-float v0, v0

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setTranslationX(F)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;->getAddSplitPanelMargin()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setPivotX(F)V

    goto :goto_5d

    :cond_50
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;->getAddSplitPanelMargin()I

    move-result v4

    sub-int/2addr v0, v4

    int-to-float v0, v0

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->setPivotX(F)V

    :goto_5d
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;->getAddSplitPanelScale()F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setScaleX(F)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/addtile/AddTileCalculator;->getAddSplitPanelScale()F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->setScaleY(F)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setPivotY(F)V

    return-void

    :cond_75
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setTranslationX(F)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setScaleX(F)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->setScaleY(F)V

    return-void
.end method

.method public final updateResource(Ljava/lang/String;Z)V
    .registers 39

    move-object/from16 v0, p0

    move/from16 v1, p2

    sget-object v2, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v2}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const-string v4, " isLandSplitMode="

    const-string v5, " reason="

    const-string/jumbo v6, "updateResource: updateLandSplitMode="

    invoke-static {v6, v4, v5, v1, v3}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "QuickSettings"

    const-string v6, "OplusQSRootViewComponent"

    const/4 v7, 0x0

    const/16 v8, 0x8

    invoke-static {v5, v6, v4, v7, v8}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->getSuperPowerSaveMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    iget-object v9, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    if-eqz v4, :cond_4d

    invoke-virtual {v9}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getAHeight()I

    move-result v4

    goto :goto_55

    :cond_4d
    invoke-virtual {v9}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC5Height()I

    move-result v4

    :goto_55
    iget-object v9, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    instance-of v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v11, :cond_62

    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_63

    :cond_62
    move-object v10, v7

    :goto_63
    if-eqz v10, :cond_67

    iput v4, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :cond_67
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v9, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->quickEntrance:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-nez v9, :cond_74

    move-object v10, v7

    goto :goto_75

    :cond_74
    move-object v10, v9

    :goto_75
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v12, v11, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v12, :cond_80

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_81

    :cond_80
    move-object v11, v7

    :goto_81
    if-eqz v11, :cond_8f

    iget-object v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v12}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v12

    invoke-virtual {v12}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getAHeight()I

    move-result v12

    iput v12, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    :cond_8f
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v10, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->fakeStatusContainerController:Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;

    iget-object v11, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v11}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v11

    invoke-virtual {v11}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getStatusBarRealHeight()I

    move-result v11

    invoke-virtual {v10, v4, v11}, Lcom/oplus/systemui/plugins/qs/seamless/SeparateQSFakeStatusController;->updateTopSpace(II)V

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isFullyCollapsed()Z

    move-result v4

    if-eqz v4, :cond_b0

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;->initStatusWhenExpandStarted()V

    :cond_b0
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->qsBottomComponent:Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/bottom/OplusQSBottomComponent;->updateBottomSpacing()V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->viewpagerRect:Landroid/graphics/Rect;

    iget-object v10, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->otherTilesContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v10, :cond_bd

    move-object v11, v7

    goto :goto_be

    :cond_bd
    move-object v11, v10

    :goto_be
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getLeft()I

    move-result v11

    if-nez v10, :cond_c6

    move-object v12, v7

    goto :goto_c7

    :cond_c6
    move-object v12, v10

    :goto_c7
    invoke-virtual {v12}, Landroid/view/ViewGroup;->getTop()I

    move-result v12

    if-nez v10, :cond_cf

    move-object v13, v7

    goto :goto_d0

    :cond_cf
    move-object v13, v10

    :goto_d0
    invoke-virtual {v13}, Landroid/view/ViewGroup;->getRight()I

    move-result v13

    if-nez v10, :cond_d8

    move-object v14, v7

    goto :goto_d9

    :cond_d8
    move-object v14, v10

    :goto_d9
    invoke-virtual {v14}, Landroid/view/ViewGroup;->getBottom()I

    move-result v14

    invoke-virtual {v4, v11, v12, v13, v14}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerRect:Landroid/graphics/Rect;

    iget-object v11, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->personalContainerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-nez v11, :cond_e8

    move-object v12, v7

    goto :goto_e9

    :cond_e8
    move-object v12, v11

    :goto_e9
    invoke-virtual {v12}, Landroid/view/ViewGroup;->getLeft()I

    move-result v12

    if-nez v11, :cond_f1

    move-object v13, v7

    goto :goto_f2

    :cond_f1
    move-object v13, v11

    :goto_f2
    invoke-virtual {v13}, Landroid/view/ViewGroup;->getTop()I

    move-result v13

    if-nez v11, :cond_fa

    move-object v14, v7

    goto :goto_fb

    :cond_fa
    move-object v14, v11

    :goto_fb
    invoke-virtual {v14}, Landroid/view/ViewGroup;->getRight()I

    move-result v14

    if-nez v11, :cond_103

    move-object v15, v7

    goto :goto_104

    :cond_103
    move-object v15, v11

    :goto_104
    invoke-virtual {v15}, Landroid/view/ViewGroup;->getBottom()I

    move-result v15

    invoke-virtual {v4, v12, v13, v14, v15}, Landroid/graphics/Rect;->set(IIII)V

    const v4, 0x7f071ad3

    const/4 v14, 0x4

    const/4 v15, 0x7

    const/4 v7, 0x6

    const/4 v13, 0x0

    if-eqz v1, :cond_45e

    sget-object v17, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->Companion:Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;

    invoke-virtual/range {v17 .. v17}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager$Companion;->getInstance()Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;

    move-result-object v12

    invoke-virtual {v12, v3}, Lcom/oplus/systemui/qs/base/temporarilyinfo/TemporarilyInfoManager;->setLandSplitLayout(Z)V

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isLandSplitMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2d6

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v12

    iget v12, v12, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v12, v12, 0x2

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v8

    sub-int/2addr v12, v8

    sget-object v8, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->Companion:Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v8, v4}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->cellZoneWidth()I

    move-result v4

    sub-int v23, v12, v4

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v4, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_16b

    const/4 v12, 0x0

    goto :goto_16c

    :cond_16b
    move-object v12, v9

    :goto_16c
    invoke-virtual {v12}, Landroid/view/ViewGroup;->getId()I

    move-result v12

    invoke-virtual {v4, v12, v7, v13, v7}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_179

    const/4 v12, 0x0

    goto :goto_17a

    :cond_179
    move-object v12, v9

    :goto_17a
    invoke-virtual {v12}, Landroid/view/ViewGroup;->getId()I

    move-result v12

    invoke-virtual {v4, v12, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_187

    const/4 v12, 0x0

    goto :goto_188

    :cond_187
    move-object v12, v9

    :goto_188
    invoke-virtual {v12}, Landroid/view/ViewGroup;->getId()I

    move-result v12

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v15, 0x3

    invoke-virtual {v4, v12, v15, v7, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_19c

    const/4 v7, 0x0

    goto :goto_19d

    :cond_19c
    move-object v7, v9

    :goto_19d
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v14, v13, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v15, v13, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v19

    const/16 v21, 0x0

    const/16 v22, 0x6

    const/16 v20, 0x6

    move-object/from16 v18, v4

    invoke-virtual/range {v18 .. v23}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const v12, 0x7f0a0bb0

    const/4 v15, 0x7

    invoke-virtual {v4, v7, v15, v12, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFakeLayout()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v13, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFakeLayout()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    const/4 v15, 0x6

    invoke-virtual {v4, v7, v15, v13, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFakeLayout()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_201

    const/4 v7, 0x0

    goto :goto_202

    :cond_201
    move-object v7, v11

    :goto_202
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_20f

    const/4 v7, 0x0

    goto :goto_210

    :cond_20f
    move-object v7, v11

    :goto_210
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_21e

    const/4 v7, 0x0

    goto :goto_21f

    :cond_21e
    move-object v7, v11

    :goto_21f
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    iget-object v13, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v13}, Landroid/view/ViewGroup;->getId()I

    move-result v13

    const/4 v12, 0x3

    invoke-virtual {v4, v7, v12, v13, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    const v7, 0x7f0a0a59

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    const v12, 0x7f0a0bb0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v12}, Landroid/view/ViewGroup;->getId()I

    move-result v12

    const/4 v13, 0x3

    invoke-virtual {v4, v7, v13, v12, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_250

    const/4 v7, 0x0

    goto :goto_251

    :cond_250
    move-object v7, v10

    :goto_251
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const v12, 0x7f0a0bb0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v15, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_262

    const/4 v7, 0x0

    goto :goto_263

    :cond_262
    move-object v7, v10

    :goto_263
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_270

    const/4 v7, 0x0

    goto :goto_271

    :cond_270
    move-object v7, v10

    :goto_271
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    iget-object v12, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v12}, Landroid/view/ViewGroup;->getId()I

    move-result v12

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v12, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_285

    const/4 v7, 0x0

    goto :goto_286

    :cond_285
    move-object v7, v10

    :goto_286
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v12, 0x0

    invoke-virtual {v4, v7, v14, v12, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_294

    const/4 v7, 0x0

    goto :goto_295

    :cond_294
    move-object v7, v10

    :goto_295
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const v12, 0x7f0a0b6e

    const/4 v15, 0x6

    invoke-virtual {v4, v12, v15, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_2a6

    const/4 v7, 0x0

    goto :goto_2a7

    :cond_2a6
    move-object v7, v10

    :goto_2a7
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v13, 0x7

    invoke-virtual {v4, v12, v13, v7, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_2b5

    const/4 v7, 0x0

    goto :goto_2b6

    :cond_2b5
    move-object v7, v10

    :goto_2b6
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v27

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v8, v7}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v7

    const/4 v8, 0x1

    const/4 v12, 0x0

    invoke-virtual {v7, v8, v12, v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->cellZoneHeight(ZZZ)I

    move-result v29

    const v25, 0x7f0a0b6e

    const/16 v26, 0x3

    const/16 v28, 0x3

    move-object/from16 v24, v4

    invoke-virtual/range {v24 .. v29}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    goto/16 :goto_429

    :cond_2d6
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v4, v7}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_2e3

    const/4 v7, 0x0

    goto :goto_2e4

    :cond_2e3
    move-object v7, v9

    :goto_2e4
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v15, 0x6

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_2f2

    const/4 v7, 0x0

    goto :goto_2f3

    :cond_2f2
    move-object v7, v9

    :goto_2f3
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v12, 0x0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_302

    const/4 v7, 0x0

    goto :goto_303

    :cond_302
    move-object v7, v9

    :goto_303
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v12, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_311

    const/4 v7, 0x0

    goto :goto_312

    :cond_311
    move-object v7, v9

    :goto_312
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    if-nez v9, :cond_325

    const/4 v8, 0x0

    goto :goto_326

    :cond_325
    move-object v8, v9

    :goto_326
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getId()I

    move-result v8

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v8, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v15, 0x6

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v12, 0x0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFakeLayout()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    if-nez v9, :cond_355

    const/4 v8, 0x0

    goto :goto_356

    :cond_355
    move-object v8, v9

    :goto_356
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getId()I

    move-result v8

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v8, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFakeLayout()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    const/4 v15, 0x6

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->getFakeLayout()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getId()I

    move-result v7

    const/4 v12, 0x0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_381

    const/4 v7, 0x0

    goto :goto_382

    :cond_381
    move-object v7, v11

    :goto_382
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_38f

    const/4 v7, 0x0

    goto :goto_390

    :cond_38f
    move-object v7, v11

    :goto_390
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v12, 0x0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_39f

    const/4 v7, 0x0

    goto :goto_3a0

    :cond_39f
    move-object v7, v11

    :goto_3a0
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    iget-object v8, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getId()I

    move-result v8

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v8, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_3b4

    const/4 v7, 0x0

    goto :goto_3b5

    :cond_3b4
    move-object v7, v11

    :goto_3b5
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    invoke-virtual {v4, v7, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_3c2

    const/4 v7, 0x0

    goto :goto_3c3

    :cond_3c2
    move-object v7, v10

    :goto_3c3
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v15, 0x6

    invoke-virtual {v4, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_3d1

    const/4 v7, 0x0

    goto :goto_3d2

    :cond_3d1
    move-object v7, v10

    :goto_3d2
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v12, 0x0

    const/4 v13, 0x7

    invoke-virtual {v4, v7, v13, v12, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_3e1

    const/4 v7, 0x0

    goto :goto_3e2

    :cond_3e1
    move-object v7, v10

    :goto_3e2
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    if-nez v11, :cond_3ea

    const/4 v8, 0x0

    goto :goto_3eb

    :cond_3ea
    move-object v8, v11

    :goto_3eb
    invoke-virtual {v8}, Landroid/view/ViewGroup;->getId()I

    move-result v8

    const/4 v15, 0x3

    invoke-virtual {v4, v7, v15, v8, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_3f9

    const/4 v7, 0x0

    goto :goto_3fa

    :cond_3f9
    move-object v7, v10

    :goto_3fa
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v12, 0x0

    invoke-virtual {v4, v7, v14, v12, v14}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    const v12, 0x7f0a0b6e

    const/4 v15, 0x6

    invoke-virtual {v4, v12, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->clear(II)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_411

    const/4 v7, 0x0

    goto :goto_412

    :cond_411
    move-object v7, v10

    :goto_412
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v13, 0x7

    invoke-virtual {v4, v12, v13, v7, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_420

    const/4 v7, 0x0

    goto :goto_421

    :cond_420
    move-object v7, v10

    :goto_421
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v7

    const/4 v15, 0x3

    invoke-virtual {v4, v12, v15, v7, v15}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIII)V

    :goto_429
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v7, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v4, v7}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "updateLandSplitMode: isLandSplit="

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v7, 0x8

    invoke-static {v5, v6, v3, v4, v7}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    const-string/jumbo v3, "updateLandSplitMode"

    invoke-virtual {v0, v3}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->reset(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v3, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    new-instance v6, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;

    const/4 v12, 0x0

    invoke-direct {v6, v12}, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;-><init>(I)V

    iput-object v0, v6, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent$updateResource$1;->this$0:Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_45f

    :cond_45e
    const/4 v4, 0x0

    :goto_45f
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v6, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3, v6}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isLandSplitMode()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v6

    invoke-virtual {v6}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isLargeScreen()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    sget-object v7, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->Companion:Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v8

    const/4 v12, 0x1

    invoke-virtual {v8, v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getCellSize(Z)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;

    move-result-object v8

    invoke-virtual {v8}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;->getCellWidth()I

    move-result v8

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v7, v13}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v13

    invoke-virtual {v13, v3, v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getGridInfo(ZZ)Ljava/util/List;

    move-result-object v13

    const/4 v12, 0x0

    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/oplusos/systemui/common/model/SpanSize;

    invoke-virtual {v13}, Lcom/oplusos/systemui/common/model/SpanSize;->getColSpan()I

    move-result v12

    mul-int/2addr v12, v8

    iget-object v8, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    if-eqz v6, :cond_4c5

    invoke-virtual {v8}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getMinMargin()I

    move-result v8

    mul-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v12

    goto :goto_4cd

    :cond_4c5
    invoke-virtual {v8}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v8

    invoke-virtual {v8}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getWidth()I

    move-result v8

    :goto_4cd
    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v7, v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v12

    const/4 v13, 0x1

    invoke-virtual {v12, v13}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getCellSize(Z)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;

    move-result-object v12

    invoke-virtual {v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;->getCellWidth()I

    move-result v12

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-virtual {v7, v15}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v15

    invoke-virtual {v15, v3, v13}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getGridInfo(ZZ)Ljava/util/List;

    move-result-object v15

    const/4 v13, 0x0

    invoke-interface {v15, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/oplusos/systemui/common/model/SpanSize;

    invoke-virtual {v15}, Lcom/oplusos/systemui/common/model/SpanSize;->getColSpan()I

    move-result v13

    mul-int/2addr v13, v12

    sub-int v12, v8, v13

    div-int/lit8 v12, v12, 0x2

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    const v15, 0x7f071b45

    invoke-virtual {v13, v15}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v13

    float-to-int v13, v13

    add-int v15, v13, v12

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    move/from16 v16, v14

    if-eqz v3, :cond_516

    move v14, v13

    :goto_513
    move-object/from16 v19, v2

    goto :goto_518

    :cond_516
    move v14, v15

    goto :goto_513

    :goto_518
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v2

    if-eqz v3, :cond_51f

    goto :goto_520

    :cond_51f
    move v13, v15

    :goto_520
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v15

    invoke-virtual {v4, v14, v2, v13, v15}, Landroid/view/ViewGroup;->setPaddingRelative(IIII)V

    if-nez v9, :cond_52b

    const/4 v2, 0x0

    goto :goto_52c

    :cond_52b
    move-object v2, v9

    :goto_52c
    if-eqz v3, :cond_530

    const/4 v4, 0x0

    goto :goto_531

    :cond_530
    move v4, v12

    :goto_531
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v13

    if-eqz v3, :cond_539

    const/4 v14, 0x0

    goto :goto_53a

    :cond_539
    move v14, v12

    :goto_53a
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v15

    invoke-virtual {v2, v4, v13, v14, v15}, Landroid/view/ViewGroup;->setPaddingRelative(IIII)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v2, :cond_546

    const/4 v2, 0x0

    :cond_546
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v4

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v13

    invoke-virtual {v2, v12, v4, v12, v13}, Landroid/view/ViewGroup;->setPaddingRelative(IIII)V

    if-nez v10, :cond_555

    const/4 v2, 0x0

    goto :goto_556

    :cond_555
    move-object v2, v10

    :goto_556
    if-nez v6, :cond_55d

    if-eqz v3, :cond_55b

    goto :goto_55d

    :cond_55b
    const/4 v4, 0x0

    goto :goto_55e

    :cond_55d
    :goto_55d
    const/4 v4, 0x1

    :goto_55e
    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/RecyclerView;->setClipToPadding(Z)V

    sget-object v2, Lcom/oplus/systemui/qs/base/widget/recyclerview/ParallelCOUIRecyclerView;->Companion:Lcom/oplus/systemui/qs/base/widget/recyclerview/ParallelCOUIRecyclerView$Companion;

    if-nez v10, :cond_567

    const/4 v4, 0x0

    goto :goto_568

    :cond_567
    move-object v4, v10

    :goto_568
    invoke-virtual {v2, v4, v6}, Lcom/oplus/systemui/qs/base/widget/recyclerview/ParallelCOUIRecyclerView$Companion;->handleIgnoreParentBounds(Landroidx/recyclerview/widget/RecyclerView;Z)V

    if-nez v10, :cond_56f

    const/4 v4, 0x0

    goto :goto_570

    :cond_56f
    move-object v4, v10

    :goto_570
    if-nez v6, :cond_577

    if-eqz v3, :cond_575

    goto :goto_577

    :cond_575
    const/4 v13, 0x0

    goto :goto_578

    :cond_577
    :goto_577
    const/4 v13, 0x1

    :goto_578
    invoke-virtual {v2, v4, v13}, Lcom/oplus/systemui/qs/base/widget/recyclerview/ParallelCOUIRecyclerView$Companion;->handleClipSplitParentBounds(Landroidx/recyclerview/widget/RecyclerView;Z)V

    if-nez v10, :cond_57f

    const/4 v2, 0x0

    goto :goto_580

    :cond_57f
    move-object v2, v10

    :goto_580
    instance-of v4, v2, Lcom/oplus/systemui/qs/base/widget/recyclerview/ParallelCOUIRecyclerView;

    if-eqz v4, :cond_587

    check-cast v2, Lcom/oplus/systemui/qs/base/widget/recyclerview/ParallelCOUIRecyclerView;

    goto :goto_588

    :cond_587
    const/4 v2, 0x0

    :goto_588
    if-eqz v2, :cond_5a9

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    instance-of v4, v2, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    if-eqz v4, :cond_595

    check-cast v2, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    goto :goto_596

    :cond_595
    const/4 v2, 0x0

    :goto_596
    if-eqz v2, :cond_5a9

    invoke-virtual {v2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object v2

    if-eqz v2, :cond_5a9

    if-nez v6, :cond_5a5

    if-eqz v3, :cond_5a3

    goto :goto_5a5

    :cond_5a3
    const/4 v4, 0x0

    goto :goto_5a6

    :cond_5a5
    :goto_5a5
    const/4 v4, 0x1

    :goto_5a6
    invoke-virtual {v2, v4}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->setNotSupportDragXAnima(Z)V

    :cond_5a9
    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-eqz v3, :cond_5e7

    if-nez v9, :cond_5b1

    const/4 v3, 0x0

    goto :goto_5b2

    :cond_5b1
    move-object v3, v9

    :goto_5b2
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    const/4 v13, 0x0

    invoke-virtual {v2, v3, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_5c0

    const/4 v3, 0x0

    goto :goto_5c1

    :cond_5c0
    move-object v3, v9

    :goto_5c1
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getBottonZoneWidthLand()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    const/4 v13, 0x0

    invoke-virtual {v2, v3, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    const v3, 0x7f0a0b6e

    invoke-virtual {v2, v3, v13}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    goto :goto_63a

    :cond_5e7
    if-nez v9, :cond_5eb

    const/4 v3, 0x0

    goto :goto_5ec

    :cond_5eb
    move-object v3, v9

    :goto_5ec
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getButtonZoneHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_603

    const/4 v3, 0x0

    goto :goto_604

    :cond_603
    move-object v3, v9

    :goto_604
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    invoke-virtual {v2, v3, v8}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    invoke-virtual {v2, v3, v8}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    const v3, 0x7f0a0b6e

    invoke-virtual {v2, v3, v8}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_624

    const/4 v3, 0x0

    goto :goto_625

    :cond_624
    move-object v3, v11

    :goto_625
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    invoke-virtual {v2, v3, v8}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_632

    const/4 v3, 0x0

    goto :goto_633

    :cond_632
    move-object v3, v10

    :goto_633
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    invoke-virtual {v2, v3, v8}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    :goto_63a
    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getId()I

    move-result v3

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getStatusBarRealHeight()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainHeight(II)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2, v3}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lcom/oplusos/systemui/common/feature/FeatureOption;->INSTANCE:Lcom/oplusos/systemui/common/feature/FeatureOption;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/oplusos/systemui/common/feature/FeatureOption;->isTablet()Z

    move-result v3

    if-eqz v3, :cond_6ca

    iget-boolean v2, v2, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->isCenterHole:Z

    if-eqz v2, :cond_6ca

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v2

    const/4 v13, 0x1

    if-ne v2, v13, :cond_683

    move v2, v13

    goto :goto_684

    :cond_683
    const/4 v2, 0x0

    :goto_684
    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    move-result v3

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getHoleBottom()I

    move-result v4

    if-eqz v2, :cond_69e

    if-eq v3, v13, :cond_6a3

    :cond_69e
    if-nez v2, :cond_6a7

    const/4 v15, 0x3

    if-ne v3, v15, :cond_6a7

    :cond_6a3
    sub-int v2, v4, v12

    if-gez v2, :cond_6a8

    :cond_6a7
    const/4 v2, 0x0

    :cond_6a8
    iget-object v3, v0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v3, Lcom/oplus/systemui/plugins/qs/OplusQSRootView;

    const v4, 0x7f0a0b78

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->requireViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v6, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v6, :cond_6c0

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    goto :goto_6c1

    :cond_6c0
    const/4 v4, 0x0

    :goto_6c1
    if-nez v4, :cond_6c4

    goto :goto_6ca

    :cond_6c4
    invoke-virtual {v4, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6ca
    :goto_6ca
    invoke-virtual/range {v19 .. v19}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isPrivacyIconInQuickEntrance()Z

    move-result v2

    if-eqz v2, :cond_6da

    if-nez v9, :cond_6d8

    const/4 v3, 0x0

    goto :goto_6dc

    :cond_6d8
    move-object v3, v9

    goto :goto_6dc

    :cond_6da
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    :goto_6dc
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v4

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v6

    if-eqz v6, :cond_6fe

    invoke-static {v5}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6fe

    const-string v5, ", padding: "

    const-string v6, "OplusQSRootViewComponent-->"

    const-string/jumbo v8, "updateHeaderAndPrivacy shouldChangePrivacyPlace:"

    invoke-static {v8, v4, v5, v6, v2}, Lcom/oplus/keyguard/KeyguardVFXController$$ExternalSyntheticOutline0;->m(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    const-string v5, "SystemUi--QuickSettings"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6fe
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    iget-object v5, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_70f

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    goto :goto_726

    :cond_70f
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-nez v9, :cond_719

    const/4 v5, 0x0

    goto :goto_71a

    :cond_719
    move-object v5, v9

    :goto_71a
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_725

    if-nez v9, :cond_723

    goto :goto_725

    :cond_723
    move-object v4, v9

    goto :goto_726

    :cond_725
    :goto_725
    const/4 v4, 0x0

    :goto_726
    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, -0x2

    if-nez v5, :cond_7ee

    if-eqz v4, :cond_734

    iget-object v5, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_734
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_73f

    goto/16 :goto_7ee

    :cond_73f
    if-nez v9, :cond_743

    const/4 v4, 0x0

    goto :goto_744

    :cond_743
    move-object v4, v9

    :goto_744
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    iget-object v5, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    if-eqz v4, :cond_7e1

    new-instance v3, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    const/4 v12, 0x0

    invoke-direct {v3, v12, v6}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v9, :cond_759

    const/4 v3, 0x0

    goto :goto_75a

    :cond_759
    move-object v3, v9

    :goto_75a
    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_765

    const/4 v4, 0x0

    goto :goto_766

    :cond_765
    move-object v4, v9

    :goto_766
    invoke-virtual {v3, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f071aee

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v29

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getId()I

    move-result v25

    const v27, 0x7f0a0bb1

    const/16 v28, 0x7

    const/16 v26, 0x6

    move-object/from16 v24, v3

    invoke-virtual/range {v24 .. v29}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getId()I

    move-result v25

    const v27, 0x7f0a0bc2

    const/16 v28, 0x6

    const/16 v26, 0x7

    move-object/from16 v24, v3

    invoke-virtual/range {v24 .. v29}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getId()I

    move-result v31

    const/16 v34, 0x4

    const/16 v35, 0x0

    const/16 v32, 0x4

    const/16 v33, 0x0

    move-object/from16 v30, v3

    invoke-virtual/range {v30 .. v35}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getId()I

    move-result v25

    const/16 v28, 0x3

    const/16 v29, 0x0

    const/16 v26, 0x3

    const/16 v27, 0x0

    move-object/from16 v24, v3

    invoke-virtual/range {v24 .. v29}, Landroidx/constraintlayout/widget/ConstraintSet;->connect(IIIII)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getId()I

    move-result v4

    const/4 v12, 0x0

    invoke-virtual {v3, v4, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->constrainWidth(II)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_7dc

    const/4 v4, 0x0

    goto :goto_7dd

    :cond_7dc
    move-object v4, v9

    :goto_7dd
    invoke-virtual {v3, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    goto :goto_7ee

    :cond_7e1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->privacyView:Lcom/oplus/systemui/plugins/qs/privacy/ui/view/OplusQSPrivacyContainerView;

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_7ee
    :goto_7ee
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->headerView:Landroid/view/View;

    if-eqz v3, :cond_815

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    invoke-direct {v4, v12, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x3f800000    # 1.0f

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    if-eqz v2, :cond_800

    const/4 v2, 0x0

    goto :goto_80f

    :cond_800
    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f071b25

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    :goto_80f
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_815
    invoke-static/range {v19 .. v19}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f071ad3

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    if-eqz v2, :cond_832

    move v12, v3

    goto :goto_833

    :cond_832
    const/4 v12, 0x0

    :goto_833
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3, v4}, Landroidx/constraintlayout/widget/ConstraintSet;->clone(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-eqz v2, :cond_87f

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v7, v4}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v13, 0x1

    invoke-virtual {v4, v13, v13, v5}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->cellZoneHeight(ZZZ)I

    move-result v4

    iget-object v6, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v6}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v6

    invoke-virtual {v6}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC2Height()I

    move-result v6

    add-int/2addr v6, v4

    const v4, 0x7f0a0a59

    const/4 v15, 0x3

    invoke-virtual {v3, v4, v15, v6}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getCellSize(Z)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;->getCellWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x4

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v5, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getId()I

    move-result v5

    add-int/2addr v3, v12

    neg-int v3, v3

    const/4 v13, 0x7

    invoke-virtual {v4, v5, v13, v3}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    goto :goto_88a

    :cond_87f
    const/4 v13, 0x7

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v13, v5}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    :goto_88a
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v11, :cond_88f

    const/4 v11, 0x0

    :cond_88f
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    invoke-virtual {v3, v4, v13, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_89c

    const/4 v4, 0x0

    goto :goto_89d

    :cond_89c
    move-object v4, v10

    :goto_89d
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    const/4 v15, 0x6

    invoke-virtual {v3, v4, v15, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    const v4, 0x7f0a0a59

    invoke-virtual {v3, v4, v13, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    if-eqz v2, :cond_8ba

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getAWidthLand()I

    move-result v12

    goto :goto_8bb

    :cond_8ba
    const/4 v12, 0x0

    :goto_8bb
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v9, :cond_8c0

    const/4 v9, 0x0

    :cond_8c0
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    const/4 v15, 0x6

    invoke-virtual {v3, v4, v15, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    if-eqz v2, :cond_8e0

    sget-object v3, Lcom/oplus/systemui/qs/base/util/QsColorUtil;->INSTANCE:Lcom/oplus/systemui/qs/base/util/QsColorUtil;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-boolean v3, Lcom/oplus/systemui/qs/base/util/QsColorUtil;->isSuperPowerSaveState:Z

    if-eqz v3, :cond_8de

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC2Height()I

    move-result v12

    goto :goto_90d

    :cond_8de
    const/4 v12, 0x0

    goto :goto_90d

    :cond_8e0
    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getPersonalRowCount()I

    move-result v3

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    if-nez v3, :cond_8f9

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC2Height()I

    move-result v12

    goto :goto_90d

    :cond_8f9
    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC4Height()I

    move-result v3

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getEditABottomBorderMargin()I

    move-result v4

    sub-int v12, v3, v4

    :goto_90d
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    if-nez v10, :cond_912

    const/4 v10, 0x0

    :cond_912
    invoke-virtual {v10}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    const/4 v15, 0x3

    invoke-virtual {v3, v4, v15, v12}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    if-eqz v2, :cond_92b

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v2

    const/4 v12, 0x0

    const/4 v13, 0x1

    invoke-virtual {v2, v13, v12, v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->cellZoneHeight(ZZZ)I

    move-result v2

    goto :goto_938

    :cond_92b
    const/4 v12, 0x0

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v2

    invoke-virtual {v2, v12, v12, v12}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->cellZoneHeight(ZZZ)I

    move-result v2

    :goto_938
    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v4, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->bottomArea:Landroid/view/ViewGroup;

    if-nez v4, :cond_940

    const/4 v7, 0x0

    goto :goto_941

    :cond_940
    move-object v7, v4

    :goto_941
    invoke-virtual {v7}, Landroid/view/ViewGroup;->getId()I

    move-result v4

    const/4 v15, 0x3

    invoke-virtual {v3, v4, v15, v2}, Landroidx/constraintlayout/widget/ConstraintSet;->setMargin(III)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->tmpConstraintSet:Landroidx/constraintlayout/widget/ConstraintSet;

    iget-object v3, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->panelContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2, v3}, Landroidx/constraintlayout/widget/ConstraintSet;->applyTo(Landroidx/constraintlayout/widget/ConstraintLayout;)V

    iget-object v2, v0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->nodes:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_956
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_96a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/oplus/systemui/plugins/qs/IQsComponent;

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-interface {v3, v1, v4}, Lcom/oplus/systemui/plugins/qs/IQsComponent;->updateResource(ZLandroid/content/Context;)V

    goto :goto_956

    :cond_96a
    return-void
.end method

.method public final updateStatusBarTopMargin()V
    .registers 5

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->statusBarContainer:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-boolean v2, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->isEditMode:Z

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    if-eqz v2, :cond_22

    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC5Height()I

    move-result v2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/OplusQSRootViewComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getStatusBarRealHeight()I

    move-result p0

    sub-int/2addr v2, p0

    goto :goto_2a

    :cond_22
    invoke-virtual {v3}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC5Height()I

    move-result v2

    :goto_2a
    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

