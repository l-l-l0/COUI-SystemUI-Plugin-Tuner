.class public final Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;
.super Lcom/oplus/systemui/qs/base/util/ViewController;
.source "go/retraceme 777fc5197934b5583aa5fdc1722c105944f842fb970c6a9ffafbccbc8d2eef9f"

# interfaces
.implements Lcom/oplus/systemui/plugins/qs/IQsComponent;
.implements Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation;
.implements Lcom/oplus/systemui/plugins/qs/editmodeswitch/IEditModeSwitcher;
.implements Lcom/oplus/systemui/qs/base/springtransition/ITransitionDesc;


# static fields
.field private static final ACTION_TALKBACK_SWITCH_CHAGNED:Ljava/lang/String; = "app.intent.action.TALKBACK_SWITCH_CHAGNED"

.field public static final Companion:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$Companion;

.field private static final TAG:Ljava/lang/String; = "OplusQSPersonalComponent"


# instance fields
.field public final synthetic $$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

.field private final abilityForViewHolder:Lcom/oplus/systemui/plugins/qs/customize/view/IHostContainerAbility;

.field private addingArea:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

.field private final animationListener:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$animationListener$1;

.field private final cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

.field private final cellSizeChangeProxy$delegate:Lkotlin/Lazy;

.field private final customLayoutManager$delegate:Lkotlin/Lazy;

.field private final dragCallbackProxy$delegate:Lkotlin/Lazy;

.field private final dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;"
        }
    .end annotation
.end field

.field private final editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

.field private final editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

.field private final emptyPlaceHolderAction$delegate:Lkotlin/Lazy;

.field private hostAbility:Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;

.field public isNeedItemAnimator:Z

.field private final itemSpringAnimator$delegate:Lkotlin/Lazy;

.field private nodeChangedListener:Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodeChangeListener;

.field private onAdd:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2;"
        }
    .end annotation
.end field

.field private final qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

.field private final qsPersonalBorderDrawable$delegate:Lkotlin/Lazy;

.field private final recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

.field private final resizeCallBack$delegate:Lkotlin/Lazy;

.field private final sceneSwitcher$delegate:Lkotlin/Lazy;

.field private final talkbackStateObserver:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$talkbackStateObserver$1;

.field private final tileAdapter$delegate:Lkotlin/Lazy;

.field private final tileOperationHintAction:Lcom/oplus/systemui/plugins/qs/customize/component/proxy/TileOperationHintAction;


# direct methods
.method public static $r8$lambda$-R8fynEqw9UufEFhW71tXdS5Hkw(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->getLayoutManagerFromCellInfo()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p0

    return-object p0
.end method

.method public static $r8$lambda$GR8D_DMEyiR0ZJP1jfym0G_IPWg(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;
    .registers 11

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    new-instance v3, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$cellSizeChangeProxy$2$1;

    const-string/jumbo v8, "updateRecyclerViewVisible(I)V"

    const/4 v9, 0x0

    const/4 v4, 0x1

    const-class v6, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    const-string/jumbo v7, "updateRecyclerViewVisible"

    move-object v5, p0

    invoke-direct/range {v3 .. v9}, Lkotlin/jvm/internal/FunctionReference;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v5, v5, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    const/16 v6, 0x10

    move-object v4, v3

    const/4 v3, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;-><init>(Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView;ZLkotlin/jvm/functions/Function1;Lcom/oplus/systemui/plugins/qs/CellAreaProvider;I)V

    return-object v0
.end method

.method public static $r8$lambda$GSky4fhWx-TK8zbZWwuYXMl7WdU(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;Lcom/oplusos/systemui/common/model/Loc;)Lkotlin/Unit;
    .registers 4

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->hostAbility:Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;

    if-eqz p0, :cond_12

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    sget-object v1, Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;->Companion:Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent$Companion;

    invoke-virtual {v1, v0, p1}, Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent$Companion;->addEnterLoc(Landroid/os/Bundle;Lcom/oplusos/systemui/common/model/Loc;)V

    const/4 p1, 0x1

    invoke-interface {p0, p1, p1, v0}, Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;->enterAddingMode(ZZLandroid/os/Bundle;)Z

    :cond_12
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static $r8$lambda$Q_i7CPCITN1CEfflkTNOklM3n0Q(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;
    .registers 8

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    sget-object v2, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->PERSONAL_LIST:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    iget-object v4, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->hostAbility:Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;

    new-instance v5, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$dragCallbackProxy$2$1;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object p0, v5, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$dragCallbackProxy$2$1;->this$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const-string v6, "A"

    invoke-direct/range {v0 .. v6}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;Lcom/oplus/systemui/plugins/qs/customize/component/proxy/IDragHostAbility;Ljava/lang/String;)V

    return-object v0
.end method

.method public static $r8$lambda$Vh_tTdcAR9E9ID-ba24WilogCo4(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;
    .registers 2

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-direct {v0, p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;-><init>(Landroidx/recyclerview/widget/COUIRecyclerView;)V

    return-object v0
.end method

.method public static $r8$lambda$W6QGl1-RxfCi2FME2j7mCT8LsIQ(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;
    .registers 5

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object v2

    filled-new-array {v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt__CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    new-instance v2, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager$$ExternalSyntheticLambda0;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-direct {v0, v1, p0, v2}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;-><init>(Landroidx/recyclerview/widget/COUIRecyclerView;Ljava/util/List;Lkotlin/jvm/functions/Function0;)V

    return-object v0
.end method

.method public static $r8$lambda$_xgnxFmNYv7K2Rd-M-kageftqho(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;
    .registers 5

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;-><init>(Landroid/content/Context;Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;Z)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutCallbackWrapper()Lcom/oplus/systemui/qs/base/widget/recyclerview/callback/LayoutCallbackWrapper;

    move-result-object p0

    invoke-virtual {p0, v0, v3}, Lcom/oplus/systemui/qs/base/widget/recyclerview/callback/LayoutCallbackWrapper;->addLayoutCallback(Lcom/oplus/systemui/qs/base/widget/recyclerview/callback/ILayoutCallback;Z)V

    return-object v0
.end method

.method public static $r8$lambda$f0CyF-S3CdYqjTSvpKCxZ-rez0M(Lkotlin/jvm/functions/Function1;Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;ZLandroid/view/MotionEvent;)Z
    .registers 5

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p0, p2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    const/4 p2, 0x1

    if-eqz p0, :cond_12

    goto :goto_47

    :cond_12
    invoke-direct {p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    iget-boolean p0, p0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->isEditMode:Z

    if-eqz p0, :cond_48

    invoke-direct {p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    iget-boolean p0, p0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->isImmersiveOperation:Z

    if-nez p0, :cond_48

    invoke-direct {p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p0

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p3}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    float-to-int p3, p3

    invoke-virtual {p0, v0, p3}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->findUnderCapsule(II)Lcom/oplusos/systemui/common/model/Loc;

    move-result-object p0

    if-eqz p0, :cond_48

    iget-object p1, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->hostAbility:Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;

    if-eqz p1, :cond_47

    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent;->Companion:Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent$Companion;

    invoke-virtual {v0, p3, p0}, Lcom/oplus/systemui/plugins/qs/edittop/EditTopComponent$Companion;->addEnterLoc(Landroid/os/Bundle;Lcom/oplusos/systemui/common/model/Loc;)V

    invoke-interface {p1, p2, p2, p3}, Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;->enterAddingMode(ZZLandroid/os/Bundle;)Z

    :cond_47
    :goto_47
    return p2

    :cond_48
    const/4 p0, 0x0

    return p0
.end method

.method public static $r8$lambda$glWe3Pm2IX7q8se92DJVZkXmQhU(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;
    .registers 4

    new-instance v0, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;

    new-instance v1, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusEditItemAnimator;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->animationListener:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$animationListener$1;

    invoke-direct {v0, v1, p0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;-><init>(Lcom/oplus/systemui/qs/base/widget/recyclerview/AbsOplusItemAnimator;Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator$RecyclerViewAnimationListener;)V

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->setMoveDuration(J)V

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->setChangeDuration(J)V

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;->setAddAnimatorDelay(J)V

    invoke-virtual {v0, v1, v2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;->setChangeAnimatorDelay(J)V

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$Companion;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->Companion:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$Companion;

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/COUIRecyclerView;Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;Lcom/oplus/systemui/plugins/qs/customize/component/proxy/TileOperationHintAction;Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;Lcom/oplus/systemui/plugins/qs/CellAreaProvider;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/COUIRecyclerView;",
            "Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;",
            "Lcom/oplus/systemui/plugins/qs/customize/component/proxy/TileOperationHintAction;",
            "Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;",
            "Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;",
            "Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;",
            "Lcom/oplus/systemui/plugins/qs/CellAreaProvider;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/oplus/systemui/qs/base/util/ViewController;-><init>(Landroid/view/View;)V

    new-instance v0, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    sget-object v1, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/ContainerType;->PERSONAL:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/ContainerType;

    invoke-direct {v0, p1, v1, p5}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;-><init>(Landroidx/recyclerview/widget/COUIRecyclerView;Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/ContainerType;Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;)V

    iput-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    iput-object p2, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    iput-object p3, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->tileOperationHintAction:Lcom/oplus/systemui/plugins/qs/customize/component/proxy/TileOperationHintAction;

    iput-object p4, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    iput-object p5, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->qsPanelAnimatorManager:Lcom/oplus/systemui/plugins/qs/animator/QSPanelAnimatorManager;

    iput-object p6, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    iput-object p7, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->emptyPlaceHolderAction$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->sceneSwitcher$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellSizeChangeProxy$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->customLayoutManager$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->tileAdapter$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x5

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->dragCallbackProxy$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->resizeCallBack$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$dragCallbackProxy$2$1;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$dragCallbackProxy$2$1;->this$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->abilityForViewHolder:Lcom/oplus/systemui/plugins/qs/customize/view/IHostContainerAbility;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/4 p2, 0x7

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->itemSpringAnimator$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$animationListener$1;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$animationListener$1;->this$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->animationListener:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$animationListener$1;

    sget-object p1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->NON:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->addingArea:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;

    const/16 p2, 0x8

    invoke-direct {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;-><init>(I)V

    iput-object p0, p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-static {p1}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object p1

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->qsPersonalBorderDrawable$delegate:Lkotlin/Lazy;

    new-instance p1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$talkbackStateObserver$1;

    invoke-direct {p1, p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$talkbackStateObserver$1;-><init>(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)V

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->talkbackStateObserver:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$talkbackStateObserver$1;

    return-void
.end method

.method public static final synthetic access$getCellAreaProvider$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/CellAreaProvider;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    return-object p0
.end method

.method public static final synthetic access$getCustomLayoutManager(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getDragCallbackProxy(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getDragCallbackProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getEditModeSwitchAnimationManager$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editModeSwitchAnimationManager:Lcom/oplus/systemui/plugins/qs/editmodeswitch/EditModeSwitchAnimationManager;

    return-object p0
.end method

.method public static final synthetic access$getEditViewModel$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    return-object p0
.end method

.method public static final synthetic access$getNodeChangedListener$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodeChangeListener;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->nodeChangedListener:Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodeChangeListener;

    return-object p0
.end method

.method public static final synthetic access$getOnAdd$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lkotlin/jvm/functions/Function2;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onAdd:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method

.method public static final synthetic access$getQsPersonalBorderDrawable(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getRecyclerView$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Landroidx/recyclerview/widget/COUIRecyclerView;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    return-object p0
.end method

.method public static final synthetic access$getTileAdapter(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    return-object p0
.end method

.method public static final access$isEditMode(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)Z
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    iget-boolean p0, p0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->isEditMode:Z

    return p0
.end method

.method public static final access$refreshEmptyCell(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_4d

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result v2

    if-eq v1, v2, :cond_17

    move v1, p2

    goto :goto_18

    :cond_17
    move v1, v0

    :goto_18
    if-nez v1, :cond_4e

    check-cast p3, Ljava/lang/Iterable;

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    move v2, v0

    :goto_21
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-ltz v2, :cond_48

    check-cast v3, Lcom/oplusos/systemui/common/viewholder/GridData;

    invoke-virtual {v3}, Lcom/oplusos/systemui/common/viewholder/GridData;->getSize()Lcom/oplusos/systemui/common/model/SpanSize;

    move-result-object v3

    invoke-interface {p4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/oplusos/systemui/common/viewholder/GridData;

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/viewholder/GridData;->getSize()Lcom/oplusos/systemui/common/model/SpanSize;

    move-result-object v2

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    move v1, p2

    :cond_46
    move v2, v4

    goto :goto_21

    :cond_48
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->throwIndexOverflow()V

    const/4 p0, 0x0

    throw p0

    :cond_4d
    move v1, v0

    :cond_4e
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p0

    if-eqz p1, :cond_56

    if-eqz v1, :cond_57

    :cond_56
    move v0, p2

    :cond_57
    invoke-virtual {p0, p2, v0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->refreshEmptyCell(IZ)V

    return-void
.end method

.method public static final access$scrollToTarget(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;JZ)V
    .registers 8

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/oplusos/systemui/common/viewholder/GridData;

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/viewholder/GridData;->getUniqueId()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-nez v2, :cond_22

    goto :goto_26

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_25
    const/4 v1, -0x1

    :goto_26
    if-ltz v1, :cond_32

    if-eqz p3, :cond_31

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p1

    invoke-virtual {p1, v1, p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->notifyItemChanged(ILjava/lang/Object;)V

    :cond_31
    return-void

    :cond_32
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    new-instance v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$scrollToTarget$1;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p0, v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$scrollToTarget$1;->this$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    iput-wide p1, v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$scrollToTarget$1;->$targetUniqueId:J

    iput-boolean p3, v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$scrollToTarget$1;->$highlight:Z

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    const-wide/16 p0, 0x32

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public static final synthetic access$setNeedItemAnimator(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->setNeedItemAnimator(Z)V

    return-void
.end method

.method public static final synthetic access$setOnAdd$p(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;Lkotlin/jvm/functions/Function2;)V
    .registers 2

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onAdd:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method public static final access$updateContainerRowWithReallyUsed(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;)V
    .registers 7

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    goto/16 :goto_97

    :cond_11
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v1, v0}, Lkotlin/ranges/RangesKt___RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/ranges/IntProgression;->iterator()Lkotlin/collections/IntIterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_be

    invoke-virtual {v0}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->getSpecifyLoc()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/oplusos/systemui/common/model/Loc;

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/model/Loc;->getStartRow()I

    move-result v2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/oplusos/systemui/common/viewholder/GridData;

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/viewholder/GridData;->getSize()Lcom/oplusos/systemui/common/model/SpanSize;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplusos/systemui/common/model/SpanSize;->getRowSpan()I

    move-result v1

    add-int/2addr v1, v2

    :cond_5c
    :goto_5c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_97

    invoke-virtual {v0}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->getSpecifyLoc()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/oplusos/systemui/common/model/Loc;

    invoke-virtual {v3}, Lcom/oplusos/systemui/common/model/Loc;->getStartRow()I

    move-result v3

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v4

    invoke-virtual {v4}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/oplusos/systemui/common/viewholder/GridData;

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/viewholder/GridData;->getSize()Lcom/oplusos/systemui/common/model/SpanSize;

    move-result-object v2

    invoke-virtual {v2}, Lcom/oplusos/systemui/common/model/SpanSize;->getRowSpan()I

    move-result v2

    add-int/2addr v2, v3

    if-ge v1, v2, :cond_5c

    move v1, v2

    goto :goto_5c

    :cond_97
    :goto_97
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string/jumbo v2, "updateContainerRowWithReallyUsed rowCount:"

    const-string v3, ", size:"

    invoke-static {v1, v0, v2, v3}, Landroidx/compose/foundation/text/input/TextFieldBuffer$$ExternalSyntheticOutline0;->m(IILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/16 v3, 0x8

    const-string v4, "QS"

    const-string v5, "OplusQSPersonalComponent"

    invoke-static {v4, v5, v0, v2, v3}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->updateAreaRow(I)V

    return-void

    :cond_be
    invoke-static {}, Lkotlin/text/Regex$$ExternalSyntheticBUOutline0;->m()V

    return-void
.end method

.method private final getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellSizeChangeProxy$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    return-object p0
.end method

.method private final getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->customLayoutManager$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    return-object p0
.end method

.method private final getDragCallbackProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->dragCallbackProxy$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;

    return-object p0
.end method

.method private final getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->emptyPlaceHolderAction$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    return-object p0
.end method

.method private final getItemSpringAnimator()Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->itemSpringAnimator$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;

    return-object p0
.end method

.method private final getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->qsPersonalBorderDrawable$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    return-object p0
.end method

.method private final getResizeCallBack()Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$resizeCallBack$2$1;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->resizeCallBack$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$resizeCallBack$2$1;

    return-object p0
.end method

.method private final getSceneSwitcher()Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->sceneSwitcher$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;

    return-object p0
.end method

.method private final getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->tileAdapter$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    return-object p0
.end method

.method private final setNeedItemAnimator(Z)V
    .registers 7

    iget-boolean v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->isNeedItemAnimator:Z

    if-eq v0, p1, :cond_21

    const-string v0, "isNeedItemAnimator : "

    invoke-static {v0, p1}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    const-string v2, "QuickSettings"

    const-string v3, "OplusQSPersonalComponent"

    const/4 v4, 0x0

    invoke-static {v2, v3, v0, v4, v1}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    iput-boolean p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->isNeedItemAnimator:Z

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    if-eqz p1, :cond_1e

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getItemSpringAnimator()Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusItemSpringAnimator;

    move-result-object v4

    :cond_1e
    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    :cond_21
    return-void
.end method


# virtual methods
.method public bindTargetProperties(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getSceneSwitcher()Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;->bindTargetProperties(Ljava/util/Set;)V

    return-void
.end method

.method public final checkEditModeAbnormal()Z
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->checkEditModeAbnormal()Z

    move-result p0

    return p0
.end method

.method public collectProperties(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;>;>;)",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;>;>;"
        }
    .end annotation

    const-string/jumbo v0, "parent_translation_transition"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-class v1, Lcom/oplus/systemui/qs/base/springtransition/DrawableAlphaProperty;

    if-eqz v0, :cond_32

    new-instance p1, Lkotlin/Pair;

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const-class v2, Lcom/oplus/systemui/qs/base/springtransition/BoundsTransition;

    invoke-direct {p1, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Lkotlin/Pair;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object v0

    invoke-direct {p1, v0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p1, Lkotlin/Pair;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object p0

    const-class v0, Lcom/oplus/systemui/qs/base/springtransition/DrawableBoundsTransition;

    invoke-direct {p1, p0, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2

    :cond_32
    const-string v0, "adding_transition_tile_alpha"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    new-instance p1, Lkotlin/Pair;

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const-class v0, Lcom/oplus/systemui/qs/base/springtransition/FadeTransition;

    invoke-direct {p1, p0, v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2

    :cond_47
    const-string v0, "adding_transition"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_73

    sget-object p1, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isSplitAdd()Z

    move-result p1

    if-eqz p1, :cond_67

    new-instance p1, Lkotlin/Pair;

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const-class v2, Lcom/oplus/systemui/qs/base/springtransition/AlphaTransition;

    invoke-direct {p1, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_67
    new-instance p1, Lkotlin/Pair;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object p0

    invoke-direct {p1, p0, v1}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_73
    return-object p2
.end method

.method public createSpringTransition(Ljava/lang/String;)[Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;
    .registers 2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getSceneSwitcher()Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/editmodeswitch/EditModeSwitchAnimationProxyForPager;->createSpringTransition(Ljava/lang/String;)[Lcom/oplus/systemui/qs/base/springtransition/SpringTransition;

    move-result-object p0

    return-object p0
.end method

.method public final destroyComponent()V
    .registers 1

    return-void
.end method

.method public dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    const-string v0, "OplusQSPersonalComponent:start-----------------------------------------------"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    invoke-virtual {v0, p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->dump(Ljava/io/PrintWriter;[Ljava/lang/String;)V

    const-string p0, "OplusQSPersonalComponent:end-----------------------------------------------"

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public getAnimatorView(I)Landroid/view/View;
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->getAnimatorView(I)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public getSubSize()I
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->getSubSize()I

    move-result p0

    return p0
.end method

.method public injectHostAbility(Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;)V
    .registers 2

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->hostAbility:Lcom/oplus/systemui/plugins/qs/IComponentHostAbility;

    return-void
.end method

.method public final isNeedAddResponse()Z
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x1

    return p0
.end method

.method public final onBorderStatusChange(Z)V
    .registers 2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object p0

    if-eqz p1, :cond_9

    const/16 p1, 0xff

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;->setAlpha(I)V

    return-void
.end method

.method public final onCollapseQSPanelStart(Z)V
    .registers 5

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "[onCollapseQSPanelStart] "

    const-string v1, "OplusQSPersonalComponent-->"

    const-string v2, "SystemUi--QuickSettings"

    invoke-static {v0, v1, v2, p1}, Lcom/android/keyguard/OplusLockIconView$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_17
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onBorderStatusChange(Z)V

    return-void
.end method

.method public onEnterAddingMode(ZZLandroid/os/Bundle;)V
    .registers 4

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setImmersiveOperation(Z)V

    if-eqz p1, :cond_d

    sget-object p1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->PERSONAL_LIST:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    goto :goto_f

    :cond_d
    sget-object p1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->OTHER_LIST:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    :goto_f
    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->addingArea:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->getRowCount()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->updateRecyclerViewVisible(I)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onEnterAddingMode()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onBorderStatusChange(Z)V

    return-void
.end method

.method public final onEnterDragDisableMode()V
    .registers 1

    return-void
.end method

.method public onEnterDragMode(ZLandroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setImmersiveOperation(Z)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setDragMode(Z)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onEnterAddingMode()V

    return-void
.end method

.method public final onEnterEditMode(Z)V
    .registers 4

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "SystemUi--QuickSettings"

    const-string v1, "OplusQSPersonalComponent-->[onEnterEditMode]"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    sget-object v1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditIntent$EnterEditIntent;->INSTANCE:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditIntent$EnterEditIntent;

    invoke-static {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;->sendIntent$default(Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditIntent;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->updateAreaRow(I)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->updateBorderSize()V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onEnterEditMode(Z)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onBorderStatusChange(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->refreshEmptyViewHolder()V

    return-void
.end method

.method public final onExitAddingMode(Z)V
    .registers 3

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setImmersiveOperation(Z)V

    sget-object p1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->NON:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->addingArea:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->getRowCount()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->updateRecyclerViewVisible(I)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onExitAddingMode()V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onBorderStatusChange(Z)V

    return-void
.end method

.method public final onExitDragDisableMode()V
    .registers 1

    return-void
.end method

.method public final onExitDragMode()V
    .registers 3

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setImmersiveOperation(Z)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setDragMode(Z)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onExitAddingMode()V

    return-void
.end method

.method public final onExitEditMode(Z)V
    .registers 4

    invoke-static {}, Lcom/oplusos/systemui/common/util/LogUtil;->getNormalDebug()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "QuickSettings"

    invoke-static {v0}, Lcom/oplusos/systemui/common/util/LogUtil;->isTagValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "SystemUi--QuickSettings"

    const-string v1, "OplusQSPersonalComponent-->[onExitEditMode]"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_15
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    sget-object v1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditIntent$ExitEditIntent;->INSTANCE:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditIntent$ExitEditIntent;

    invoke-static {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;->sendIntent$default(Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditIntent;)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->updateBorderSize()V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onExitEditMode(Z)V

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->tileOperationHintAction:Lcom/oplus/systemui/plugins/qs/customize/component/proxy/TileOperationHintAction;

    invoke-virtual {p1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/TileOperationHintAction;->onExitEditMode()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onBorderStatusChange(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->refreshEmptyViewHolder()V

    return-void
.end method

.method public final onThemeApplied(Z)V
    .registers 2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->onThemeApplied(Z)V

    return-void
.end method

.method public final onViewAttached()V
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->onViewAttached()V

    return-void
.end method

.method public final onViewDetached()V
    .registers 13

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->onViewDetached()V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/customize/view/viewholder/EditableTileViewHolder;->Companion:Lcom/oplus/systemui/plugins/qs/customize/view/viewholder/EditableTileViewHolder$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/view/viewholder/EditableTileViewHolder$Companion;->clear()V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->Companion:Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter$Companion;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->access$getSharedRecyclerPool$cp()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->clear()V

    :cond_1a
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->editViewModel:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/TileEditViewModel;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const-string v1, "clear"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel(Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/lang/Throwable;)V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/model/GridDataCache;->INSTANCE:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/model/GridDataCache;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/model/GridDataCache;->clear()V

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->talkbackStateObserver:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$talkbackStateObserver$1;

    iget-object v1, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mReceivers:Ljava/util/HashMap;

    monitor-enter v1

    :try_start_3e
    iget-object v2, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mReceivers:Ljava/util/HashMap;

    invoke-virtual {v2, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    if-nez v2, :cond_4c

    monitor-exit v1

    return-void

    :catchall_4a
    move-exception p0

    goto :goto_a1

    :cond_4c
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    :goto_52
    if-ltz v3, :cond_9f

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;

    iput-boolean v4, v5, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->dead:Z

    const/4 v6, 0x0

    :goto_5d
    iget-object v7, v5, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v7}, Landroid/content/IntentFilter;->countActions()I

    move-result v7

    if-ge v6, v7, :cond_9c

    iget-object v7, v5, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v7, v6}, Landroid/content/IntentFilter;->getAction(I)Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mActions:Ljava/util/HashMap;

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/ArrayList;

    if-eqz v8, :cond_99

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v4

    :goto_7a
    if-ltz v9, :cond_8e

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;

    iget-object v11, v10, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->receiver:Landroid/content/BroadcastReceiver;

    if-ne v11, p0, :cond_8b

    iput-boolean v4, v10, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->dead:Z

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_8b
    add-int/lit8 v9, v9, -0x1

    goto :goto_7a

    :cond_8e
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-gtz v8, :cond_99

    iget-object v8, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mActions:Ljava/util/HashMap;

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_99
    add-int/lit8 v6, v6, 0x1

    goto :goto_5d

    :cond_9c
    add-int/lit8 v3, v3, -0x1

    goto :goto_52

    :cond_9f
    monitor-exit v1

    return-void

    :goto_a1
    monitor-exit v1
    :try_end_a2
    .catchall {:try_start_3e .. :try_end_a2} :catchall_4a

    throw p0
.end method

.method public final refreshEmptyViewHolder()V
    .registers 4

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    iget-boolean v0, v0, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->isEditMode:Z

    if-eqz v0, :cond_29

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/oplus/util/OplusAccessibilityUtil;->isTalkbackEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object v0

    new-instance v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda10;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda10;-><init>(I)V

    iput-object p0, v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda10;->f$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->setCreateEmptyViewHolder(Lkotlin/jvm/functions/Function1;)V

    return-void

    :cond_29
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->setCreateEmptyViewHolder(Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final resetNonCurrPageToExpanded()V
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->resetNonCurrPageToExpanded()V

    return-void
.end method

.method public saveLatestNoEditModeLocList(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/oplusos/systemui/common/model/Loc;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->saveLatestNoEditModeLocList(Ljava/util/List;)V

    return-void
.end method

.method public final setCusTranslationY(FII)V
    .registers 4

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0, p1, p2, p3}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->setCusTranslationY(FII)V

    return-void
.end method

.method public setEmptyTouchListener(Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/oplus/systemui/plugins/qs/proxy/EmptyAreaGestureProxy;

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    new-instance v2, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object p1, v2, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda9;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p0, v2, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$$ExternalSyntheticLambda9;->f$1:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-direct {v0, v1, v2}, Lcom/oplus/systemui/plugins/qs/proxy/EmptyAreaGestureProxy;-><init>(Landroid/view/ViewGroup;Lkotlin/jvm/functions/Function2;)V

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const/4 p1, 0x0

    invoke-static {p0, v0, p1}, Lcom/oplusos/systemui/common/view/ViewExtKt;->addOnTouchListener(Landroid/view/View;Landroid/view/View$OnTouchListener;Z)V

    return-void
.end method

.method public setLayerType(Z)V
    .registers 4

    if-eqz p1, :cond_4

    const/4 p1, 0x2

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-static {p0}, Landroidx/core/view/ViewGroupKt;->getChildren(Landroid/view/ViewGroup;)Lkotlin/sequences/Sequence;

    move-result-object p0

    invoke-interface {p0}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    goto :goto_f

    :cond_20
    return-void
.end method

.method public setListening(Z)V
    .registers 2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setListening(Z)V

    return-void
.end method

.method public setNodeNumChange(Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodeChangeListener;)V
    .registers 2

    iput-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->nodeChangedListener:Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodeChangeListener;

    return-void
.end method

.method public setPageSelectedListener(Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodePageSelectedListener;)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->setPageSelectedListener(Lcom/oplus/systemui/plugins/qs/animator/IQSExpandOrCollapseAnimation$QSNodePageSelectedListener;)V

    return-void
.end method

.method public final startComponent()V
    .registers 11

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->init()V

    invoke-static {}, Lcom/coui/appcompat/theme/COUIThemeOverlay;->getInstance()Lcom/coui/appcompat/theme/COUIThemeOverlay;

    move-result-object v0

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/coui/appcompat/theme/COUIThemeOverlay;->applyThemeOverlays(Landroid/content/Context;)V

    new-instance v0, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusPagerStaggerSnapHelper;

    invoke-direct {v0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusPagerStaggerSnapHelper;-><init>()V

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/OplusPagerStaggerSnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->getRowCount()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->updateRecyclerViewVisible(I)V

    const/16 v1, 0x32

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemViewCacheSize(I)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/COUIRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/COUIRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v1

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setPressFeedBack(Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/IPressFeedBack;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getResizeCallBack()Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$resizeCallBack$2$1;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setDeformStateChangedListener(Lcom/oplus/systemui/plugins/qs/customize/view/deformation/IDeformStateChanged;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v1

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->abilityForViewHolder:Lcom/oplus/systemui/plugins/qs/customize/view/IHostContainerAbility;

    invoke-virtual {v1, v2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->setHostContainerAbility(Lcom/oplus/systemui/plugins/qs/customize/view/IHostContainerAbility;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/COUIRecyclerView;->setOverScrollEnable(Z)V

    new-instance v2, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$updateBorderSize$$inlined$doOnLayout$1;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$updateBorderSize$$inlined$doOnLayout$1;-><init>(I)V

    iput-object p0, v2, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$updateBorderSize$$inlined$doOnLayout$1;->this$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v2}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getDragCallbackProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/DragCallbackProxy;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;->registerRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/ItemDragCallBack;)V

    invoke-virtual {p0, v1}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->onBorderStatusChange(Z)V

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v3, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->talkbackStateObserver:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$talkbackStateObserver$1;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "app.intent.action.TALKBACK_SWITCH_CHAGNED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v5, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mReceivers:Ljava/util/HashMap;

    monitor-enter v5

    :try_start_a3
    new-instance v6, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-object v4, v6, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->filter:Landroid/content/IntentFilter;

    iput-object v3, v6, Landroidx/localbroadcastmanager/content/LocalBroadcastManager$ReceiverRecord;->receiver:Landroid/content/BroadcastReceiver;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iget-object v7, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mReceivers:Ljava/util/HashMap;

    invoke-virtual {v7, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    const/4 v8, 0x1

    if-nez v7, :cond_c7

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v9, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mReceivers:Ljava/util/HashMap;

    invoke-virtual {v9, v3, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c7

    :catchall_c5
    move-exception p0

    goto :goto_109

    :cond_c7
    :goto_c7
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_ca
    invoke-virtual {v4}, Landroid/content/IntentFilter;->countActions()I

    move-result v3

    if-ge v1, v3, :cond_ee

    invoke-virtual {v4, v1}, Landroid/content/IntentFilter;->getAction(I)Ljava/lang/String;

    move-result-object v3

    iget-object v7, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mActions:Ljava/util/HashMap;

    invoke-virtual {v7, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    if-nez v7, :cond_e8

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v9, v0, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->mActions:Ljava/util/HashMap;

    invoke-virtual {v9, v3, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e8
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_ca

    :cond_ee
    monitor-exit v5
    :try_end_ef
    .catchall {:try_start_a3 .. :try_end_ef} :catchall_c5

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/qs/base/util/ViewController;->init()V

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v3, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$collectFlow$1;

    invoke-direct {v3, p0, v2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$collectFlow$1;-><init>(Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, v3}, Lcom/oplus/systemui/plugins/qs/util/RepeatWhenAttachedKt;->repeatWhenAttached(Landroid/view/View;Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function3;)Lkotlinx/coroutines/DisposableHandle;

    return-void

    :goto_109
    :try_start_109
    monitor-exit v5
    :try_end_10a
    .catchall {:try_start_109 .. :try_end_10a} :catchall_c5

    throw p0
.end method

.method public final stopDrag()V
    .registers 1

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->dragHelper:Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/drag/helper/RecyclerViewDragHelper;->stopDrag()V

    return-void
.end method

.method public final updateBorderSize()V
    .registers 5

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object v0

    invoke-static {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->tryAdjustHostSize$default(Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;)V

    iget-object v0, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5d

    invoke-virtual {v0}, Landroid/view/View;->isLayoutRequested()Z

    move-result v1

    if-nez v1, :cond_5d

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v0

    sget-object v1, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->Companion:Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$Companion;->getInstance(Landroid/content/Context;)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager;->getCellSize(Z)Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/CellCalculatorManager$CellSize;->getCellWidth()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    iget-object v3, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v3, Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v3

    if-eqz v3, :cond_44

    iget-object v3, p0, Lcom/oplus/systemui/qs/base/util/ViewController;->mView:Landroid/view/View;

    check-cast v3, Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getMeasuredWidth()I

    move-result v3

    goto :goto_48

    :cond_44
    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getWidth()I

    move-result v3

    :goto_48
    sub-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getEditALeftBorderMargin()I

    move-result v0

    sub-int/2addr v3, v0

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object v0

    iput v3, v0, Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;->leftRightBorderMargin:I

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;->updateBounds()V

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    goto :goto_6a

    :cond_5d
    new-instance v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$updateBorderSize$$inlined$doOnLayout$1;

    invoke-direct {v1, v2}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$updateBorderSize$$inlined$doOnLayout$1;-><init>(I)V

    iput-object p0, v1, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent$updateBorderSize$$inlined$doOnLayout$1;->this$0:Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :goto_6a
    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getEditATopBorderMargin()I

    move-result p0

    invoke-virtual {v0, v2, p0, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    return-void
.end method

.method public updateColor(Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V
    .registers 5

    sget-object v0, Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;->UI_MODE:Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;

    if-ne p1, v0, :cond_3c

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/oplus/systemui/qs/base/util/QsColorUtil;->isNeedDarkThemeColor(Landroid/content/Context;Z)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060dfe

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;->setBorderColor(I)V

    goto :goto_3c

    :cond_26
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getQsPersonalBorderDrawable()Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;

    move-result-object v0

    invoke-virtual {p0}, Lcom/oplus/systemui/qs/base/util/ViewController;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060dfd

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/oplus/systemui/plugins/qs/customize/component/QSPersonalBorderDrawable;->setBorderColor(I)V

    :cond_3c
    :goto_3c
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->updateColor(Lcom/android/systemui/plugins/qs/QSSpecialModeUpdateMonitor$ColorType;)V

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onConfigurationChanged()V

    return-void
.end method

.method public updateDrawable(Ljava/util/List;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/oplusos/systemui/common/model/SpanSize;",
            ">;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->updateDrawable(Ljava/util/List;Z)V

    return-void
.end method

.method public final updateIconDrawable(Z)V
    .registers 2

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->updateIconDrawable(Z)V

    return-void
.end method

.method public final updateIconTint()V
    .registers 1

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->updateIconTint()V

    return-void
.end method

.method public final updateNodeTranslationY()V
    .registers 1

    return-void
.end method

.method public updateOutline(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/oplusos/systemui/common/model/SpanSize;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->updateOutline(Ljava/util/List;)V

    return-void
.end method

.method public final updatePivotXY(IIZ)V
    .registers 4

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual {p0, p1, p2, p3}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->updatePivotXY(IIZ)V

    return-void
.end method

.method public final updateQuickEntranceDrawable()V
    .registers 1

    return-void
.end method

.method public final updateRecyclerViewVisible(I)V
    .registers 8

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;->getInstance()Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->isSplitAdd()Z

    move-result v0

    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    iget-object v2, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->addingArea:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    sget-object v3, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->NON:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v2, v3, :cond_1d

    if-nez v0, :cond_1d

    sget-object p1, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->PERSONAL_LIST:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    if-ne v2, p1, :cond_1b

    goto :goto_35

    :cond_1b
    move v4, v5

    goto :goto_35

    :cond_1d
    if-lez p1, :cond_1b

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p1

    iget-boolean p1, p1, Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;->isEditMode:Z

    if-nez p1, :cond_35

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getTileAdapter()Lcom/oplus/systemui/plugins/qs/customize/view/EditTileAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/oplusos/systemui/common/adapter/BaseRecyclerAdapter;->getDataList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1b

    :cond_35
    :goto_35
    if-eqz v4, :cond_38

    goto :goto_3a

    :cond_38
    const/16 v5, 0x8

    :goto_3a
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    if-eqz v0, :cond_50

    iget-object p1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->addingArea:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    sget-object v0, Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;->OTHER_LIST:Lcom/oplus/systemui/plugins/qs/customize/viewmodel/IntentTarget;

    if-ne p0, v0, :cond_4b

    const p0, 0x3e99999a    # 0.3f

    goto :goto_4d

    :cond_4b
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_4d
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->setAlpha(F)V

    :cond_50
    return-void
.end method

.method public updateResource(ZLandroid/content/Context;)V
    .registers 6

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCustomLayoutManager()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;

    move-result-object p2

    invoke-virtual {p2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager;->getLayoutConfig()Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/oplus/systemui/qs/base/widget/recyclerview/StaggeredPagerLayoutManager$LayoutConfig;->getRowCount()I

    move-result p2

    if-lez p2, :cond_19

    iget-object v0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->cellAreaProvider:Lcom/oplus/systemui/plugins/qs/CellAreaProvider;

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaProvider;->getCellAreaConfig()Lcom/oplus/systemui/plugins/qs/CellAreaConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig;->getC2Height()I

    move-result v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    iget-object v1, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->recyclerView:Landroidx/recyclerview/widget/COUIRecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_6f

    check-cast v2, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v0, v2, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v0, Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider;->Companion:Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;

    invoke-static {v0}, Lcom/oplus/systemui/plugins/qs/CellAreaConfig$$ExternalSyntheticOutline0;->m(Lcom/oplus/systemui/plugins/qs/OplusQSSpecialModeProvider$Companion;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz p1, :cond_3e

    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getCellSizeChangeProxy()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/CellSizeChangeProxy;->refreshGridNum()V

    :cond_3e
    invoke-direct {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->getEmptyPlaceHolderAction()Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;

    move-result-object p0

    invoke-virtual {p0}, Lcom/oplus/systemui/plugins/qs/customize/component/proxy/EmptyPlaceHolderAction;->onConfigurationChanged()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "updateResource isLandSplit:"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", updateLandSplitMode:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", rowSpan: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const/16 p2, 0x8

    const-string v0, "QuickSettings"

    const-string v1, "OplusQSPersonalComponent"

    invoke-static {v0, v1, p0, p1, p2}, Lcom/oplusos/systemui/common/util/LogUtil;->i$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/oplusos/systemui/common/util/LogUtil$IDebug;I)V

    return-void

    :cond_6f
    const-string/jumbo p0, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-static {p0}, Landroidx/core/view/ViewKt$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public final updateState(IIFFF)V
    .registers 6

    iget-object p0, p0, Lcom/oplus/systemui/plugins/qs/customize/component/OplusQSPersonalComponent;->$$delegate_0:Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;

    invoke-virtual/range {p0 .. p5}, Lcom/oplus/systemui/plugins/qs/customize/view/animation/pull/PullAnimationProxy;->updateState(IIFFF)V

    return-void
.end method

