.class public final Lcom/oplus/deviceplugin/sdk/SysUiPluginService;
.super Landroid/app/Service;
.source "go/retraceme 777fc5197934b5583aa5fdc1722c105944f842fb970c6a9ffafbccbc8d2eef9f"

# interfaces
.implements Lcom/android/systemui/plugins/qs/QsPanelPlugin;


# annotations
.annotation runtime Lcom/android/systemui/plugins/annotations/Requires;
    target = Lcom/android/systemui/plugins/qs/QsPanelPlugin;
    version = 0x1
.end annotation


# static fields
.field public static final Companion:Lcom/oplus/deviceplugin/sdk/a;

.field public static final DEVICE_SPEC:Ljava/lang/String; = "innerFake_device"

.field private static final TAG:Ljava/lang/String; = "SysUiPluginService"

.field public static isStopOver:Z


# instance fields
.field private _dataInterface:Lcom/oplus/deviceplugin/sdk/port/a;

.field private _devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

.field private _hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

.field public _isCreated:Z

.field public _isSeparateMode:Z

.field public _isSubscribedClassic:Z

.field public _isSubscribedSeparate:Z

.field private _pluginContext:Landroid/content/Context;

.field private _sysuiContext:Landroid/content/Context;

.field private _userContext:Landroid/content/Context;

.field private _workScope:Lkotlinx/coroutines/CoroutineScope;

.field public lastExpansion:F

.field private final subscriptionObserver:Lcom/oplus/deviceplugin/sdk/e;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/oplus/deviceplugin/sdk/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->Companion:Lcom/oplus/deviceplugin/sdk/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedClassic:Z

    iput-boolean v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedSeparate:Z

    iput-boolean v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    new-instance v0, Lcom/oplus/deviceplugin/sdk/e;

    invoke-direct {v0, p0}, Lcom/oplus/deviceplugin/sdk/e;-><init>(Lcom/oplus/deviceplugin/sdk/SysUiPluginService;)V

    iput-object v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->subscriptionObserver:Lcom/oplus/deviceplugin/sdk/e;

    return-void
.end method

.method public static final synthetic access$getSubscriptionObserver$p(Lcom/oplus/deviceplugin/sdk/SysUiPluginService;)Lcom/oplus/deviceplugin/sdk/e;
    .registers 1

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->subscriptionObserver:Lcom/oplus/deviceplugin/sdk/e;

    return-object p0
.end method

.method public static final synthetic access$get_dataInterface$p(Lcom/oplus/deviceplugin/sdk/SysUiPluginService;)Lcom/oplus/deviceplugin/sdk/port/a;
    .registers 1

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_dataInterface:Lcom/oplus/deviceplugin/sdk/port/a;

    return-object p0
.end method

.method public static final access$onSubscriptionChanged(Lcom/oplus/deviceplugin/sdk/SysUiPluginService;)V
    .registers 8

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    const-string/jumbo v1, "onSubscriptionChanged"

    const-string v2, "SysUiPluginService"

    invoke-virtual {v0, v2, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_userContext:Landroid/content/Context;

    if-eqz v1, :cond_45

    invoke-static {v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isSubscribedClassicDevicePanel(Landroid/content/Context;)Z

    move-result v3

    iput-boolean v3, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedClassic:Z

    invoke-static {v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isSubscribedSeparateDevicePanel(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_23

    invoke-static {v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isAlreadyAutoOpenDevicePanel(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_21

    goto :goto_23

    :cond_21
    const/4 v3, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 v3, 0x1

    :goto_24
    iput-boolean v3, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedSeparate:Z

    invoke-static {v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isSeparateNotificationQsMode(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    iget-boolean v3, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedSeparate:Z

    iget-boolean p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedClassic:Z

    const-string v4, ", isSubscribedSeparate="

    const-string v5, ", isSubscribedClassic="

    const-string/jumbo v6, "onSubscriptionChanged: isSeparateMode="

    invoke-static {v6, v4, v5, v1, v3}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    :cond_45
    return-void
.end method


# virtual methods
.method public getAllValidSize()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_c

    invoke-interface {p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->getAllValidSize()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_b

    goto :goto_c

    :cond_b
    return-object p0

    :cond_c
    :goto_c
    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getAnimatorView(I)Landroid/view/View;
    .registers 2

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_9

    invoke-interface {p0, p1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->getAnimatorView(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_9
    const/4 p0, 0x0

    return-object p0
.end method

.method public getLabel()Ljava/lang/String;
    .registers 2

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_pluginContext:Landroid/content/Context;

    if-eqz p0, :cond_c

    const v0, 0x7f130598

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_d

    :cond_c
    const/4 p0, 0x0

    :goto_d
    if-nez p0, :cond_12

    const-string/jumbo p0, "\u8bbe\u5907\u7a7a\u95f4"

    :cond_12
    return-object p0
.end method

.method public getPreviewDrawable(Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;)Landroid/graphics/drawable/Drawable;
    .registers 7

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_userContext:Landroid/content/Context;

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    goto :goto_b

    :cond_a
    move-object p0, v0

    :goto_b
    if-nez p0, :cond_e

    return-object v0

    :cond_e
    sget-object v1, Lcom/oplus/deviceplugin/sdk/utils/SystemPropertiesUtils;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/SystemPropertiesUtils;

    invoke-virtual {v1}, Lcom/oplus/deviceplugin/sdk/utils/SystemPropertiesUtils;->isRegionDomestic()Z

    move-result v1

    invoke-virtual {p1}, Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;->getColSpan()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_23

    invoke-virtual {p1}, Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;->getRowSpan()I

    move-result p1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_23

    goto :goto_24

    :cond_23
    const/4 v2, 0x0

    :goto_24
    sget-object p1, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    const-string v3, "getPreviewDrawable isRegionDomestic:"

    const-string v4, ",is2x1Card:"

    invoke-static {v3, v4, v1, v2}, Lcom/android/compose/nestedscroll/PriorityNestedScrollConnection$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v3

    const-string v4, "SysUiPluginService"

    invoke-virtual {p1, v4, v3}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v2, :cond_39

    const p1, 0x7f080a74

    goto :goto_42

    :cond_39
    if-eqz v1, :cond_3f

    const p1, 0x7f080a75

    goto :goto_42

    :cond_3f
    const p1, 0x7f080a76

    :goto_42
    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public getSpec()Ljava/lang/String;
    .registers 1

    const-string p0, "innerFake_device"

    return-object p0
.end method

.method public injectHostAbility(Lcom/android/systemui/plugins/qs/IHostAbility;)V
    .registers 5

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    const-string v1, "SysUiPluginService"

    const-string v2, "injectHostAbility"

    invoke-virtual {v0, v1, v2}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate(Landroid/content/Context;Landroid/content/Context;)V
    .registers 16

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "onCreate(), version:17.7.15-beta95b2831; object:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SysUiPluginService"

    invoke-virtual {v0, v2, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/oplus/deviceplugin/sdk/utils/ThemeUtils;->applyThemeOverlays(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_26

    sget-object v3, Lcom/oplus/deviceplugin/sdk/utils/GlobalManager;->Companion:Lcom/oplus/deviceplugin/sdk/utils/GlobalManager$Companion;

    invoke-virtual {v3}, Lcom/oplus/deviceplugin/sdk/utils/GlobalManager$Companion;->getInstance()Lcom/oplus/deviceplugin/sdk/utils/GlobalManager;

    move-result-object v3

    invoke-virtual {v3, p1, v1}, Lcom/oplus/deviceplugin/sdk/utils/GlobalManager;->init(Landroid/content/Context;Landroid/content/Context;)V

    goto :goto_28

    :cond_26
    new-instance v1, Lcom/oplus/deviceplugin/sdk/b;

    :goto_28
    const/4 v1, 0x0

    invoke-static {v1}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob(Lkotlinx/coroutines/Job;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v3

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v3

    invoke-static {v3}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {p1}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->createCurrentUserContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    new-instance v5, Lcom/oplus/deviceplugin/sdk/data/a;

    invoke-direct {v5, v4}, Lcom/oplus/deviceplugin/sdk/data/a;-><init>(Landroid/content/Context;)V

    invoke-static {v4}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isSubscribedClassicDevicePanel(Landroid/content/Context;)Z

    move-result v6

    iput-boolean v6, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedClassic:Z

    invoke-static {v4}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isSubscribedSeparateDevicePanel(Landroid/content/Context;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_58

    invoke-static {v4}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isAlreadyAutoOpenDevicePanel(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_56

    goto :goto_58

    :cond_56
    const/4 v6, 0x0

    goto :goto_59

    :cond_58
    :goto_58
    move v6, v7

    :goto_59
    iput-boolean v6, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedSeparate:Z

    invoke-static {v4}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isSeparateNotificationQsMode(Landroid/content/Context;)Z

    move-result v6

    iput-boolean v6, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    sget-object v6, Lcom/oplus/deviceplugin/sdk/utils/FluidGlassFeature;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/FluidGlassFeature;

    invoke-virtual {v6, v4}, Lcom/oplus/deviceplugin/sdk/utils/FluidGlassFeature;->loadAppFeature(Landroid/content/Context;)V

    iget-boolean v6, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedClassic:Z

    iget-boolean v8, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSubscribedSeparate:Z

    iget-boolean v9, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    const-string v10, ", _isSubscribedSeparate="

    const-string v11, ", _isSeparateMode="

    const-string/jumbo v12, "onCreate: _isSubscribedClassic="

    invoke-static {v12, v10, v11, v6, v8}, Landroidx/compose/material3/internal/TextFieldImplKt$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v2, v6}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/oplus/deviceplugin/sdk/c;

    invoke-direct {v0, v5, p0, v1}, Lcom/oplus/deviceplugin/sdk/c;-><init>(Lcom/oplus/deviceplugin/sdk/data/a;Lcom/oplus/deviceplugin/sdk/SysUiPluginService;Lkotlin/coroutines/Continuation;)V

    const/4 v2, 0x3

    invoke-static {v3, v1, v1, v0, v2}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    iput-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_sysuiContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_pluginContext:Landroid/content/Context;

    iput-object v4, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_userContext:Landroid/content/Context;

    iput-object v5, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_dataInterface:Lcom/oplus/deviceplugin/sdk/port/a;

    iput-object v3, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_workScope:Lkotlinx/coroutines/CoroutineScope;

    iput-boolean v7, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isCreated:Z

    return-void
.end method

.method public onCreateView(Landroid/view/ViewGroup;Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;Landroid/os/Bundle;)V
    .registers 16

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getClipToPadding()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "onCreateView code : spanSize = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", extras = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " parent.clipChildren = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " parent.clipToPadding = "

    invoke-static {v3, v1, v4, v2}, Lcom/android/keyguard/logging/KeyguardLogger$$ExternalSyntheticOutline0;->m(Ljava/lang/StringBuilder;ZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "SysUiPluginService"

    invoke-virtual {v0, v2, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3}, Lcom/android/systemui/plugins/qs/QsPanelPlugin;->onCreateView(Landroid/view/ViewGroup;Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;Landroid/os/Bundle;)V

    iget-boolean v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isCreated:Z

    if-nez v1, :cond_3a

    const-string p0, "Cannot create duplicate!!"

    invoke-virtual {v0, v2, p0}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3a
    const-string v1, "device_mode_key"

    const/4 v2, 0x0

    invoke-virtual {p3, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    iget-object v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz v1, :cond_48

    invoke-interface {v1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onDestroy()V

    :cond_48
    iget-object v7, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_workScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_sysuiContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_pluginContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/oplus/deviceplugin/sdk/utils/ThemeUtils;->applyThemeOverlays(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    iget-object v5, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_userContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_dataInterface:Lcom/oplus/deviceplugin/sdk/port/a;

    new-instance v3, Lcom/oplus/deviceplugin/sdk/entity/PanelBuildInfo;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    iget-object v8, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-direct {v3, p3, v8}, Lcom/oplus/deviceplugin/sdk/entity/PanelBuildInfo;-><init>(Ljava/lang/Integer;Lcom/android/systemui/plugins/qs/IHostAbility;)V

    const/4 p3, 0x0

    const-string v8, "PanelFactory"

    if-eqz v7, :cond_2de

    if-eqz v4, :cond_2de

    if-eqz v1, :cond_2de

    if-eqz v5, :cond_2de

    if-nez v6, :cond_70

    goto/16 :goto_2de

    :cond_70
    sget-object v9, Lcom/oplus/deviceplugin/sdk/utils/MaterialStateHelper;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/MaterialStateHelper;

    invoke-virtual {v9, v4}, Lcom/oplus/deviceplugin/sdk/utils/MaterialStateHelper;->registerIfNeeded(Landroid/content/Context;)V

    invoke-virtual {v3}, Lcom/oplus/deviceplugin/sdk/entity/PanelBuildInfo;->getForcePanelMode()Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_80

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    goto :goto_84

    :cond_80
    invoke-static {v5}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->getSeparateNotificationQsMode(Landroid/content/Context;)I

    move-result v9

    :goto_84
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "createPanel, notificationMode: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v8, v10}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v9, :cond_254

    new-instance v9, Lcom/oplus/deviceplugin/sdk/ui/adapter/n;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput-object v4, v9, Lcom/oplus/deviceplugin/sdk/ui/adapter/n;->a:Landroid/content/Context;

    iput-object v1, v9, Lcom/oplus/deviceplugin/sdk/ui/adapter/n;->b:Landroid/content/Context;

    new-instance v3, Lcom/oplus/deviceplugin/sdk/ui/adapter/m;

    invoke-direct {v3, v9}, Lcom/oplus/deviceplugin/sdk/ui/adapter/m;-><init>(Lcom/oplus/deviceplugin/sdk/ui/adapter/n;)V

    invoke-static {v3}, Lkotlin/LazyKt__LazyJVMKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v10

    iput-object v10, v9, Lcom/oplus/deviceplugin/sdk/ui/adapter/n;->d:Lkotlin/Lazy;

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v8, 0x7f060771

    invoke-virtual {v1, v8}, Landroid/content/Context;->getColor(I)I

    move-result v8

    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iput-object v3, v9, Lcom/oplus/deviceplugin/sdk/ui/adapter/n;->e:Landroid/graphics/drawable/GradientDrawable;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    new-instance v11, Lcom/oplus/deviceplugin/sdk/data/g;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iput-object v6, v11, Lcom/oplus/deviceplugin/sdk/data/g;->a:Lcom/oplus/deviceplugin/sdk/port/a;

    iput-object v9, v11, Lcom/oplus/deviceplugin/sdk/data/g;->b:Lcom/oplus/deviceplugin/sdk/ui/adapter/n;

    iput-object v7, v11, Lcom/oplus/deviceplugin/sdk/data/g;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/oplus/deviceplugin/sdk/data/b;

    invoke-direct {v3}, Lcom/oplus/deviceplugin/sdk/data/b;-><init>()V

    iput-object v3, v11, Lcom/oplus/deviceplugin/sdk/data/g;->d:Lcom/oplus/deviceplugin/sdk/data/b;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    new-instance v3, Lcom/oplus/deviceplugin/sdk/presenter/l;

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/oplus/deviceplugin/sdk/presenter/l;-><init>(Landroid/content/Context;Landroid/content/Context;Lcom/oplus/deviceplugin/sdk/port/a;Lkotlinx/coroutines/CoroutineScope;I)V

    new-instance v8, Lcom/oplus/deviceplugin/sdk/ui/adapter/g;

    invoke-direct {v8, v4, v6, v7, v2}, Lcom/oplus/deviceplugin/sdk/ui/adapter/g;-><init>(Landroid/content/Context;Lcom/oplus/deviceplugin/sdk/port/a;Lkotlinx/coroutines/CoroutineScope;Z)V

    new-instance v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;

    invoke-direct {v6}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    iput-object v4, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->a:Landroid/content/Context;

    iput-object v1, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->b:Landroid/content/Context;

    iput-object v9, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->c:Lcom/oplus/deviceplugin/sdk/ui/adapter/n;

    iput-object v11, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->d:Lcom/oplus/deviceplugin/sdk/data/g;

    iput-object v8, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->e:Lcom/oplus/deviceplugin/sdk/ui/adapter/g;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->f:Ljava/util/ArrayList;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v6, Lcom/oplus/deviceplugin/sdk/ui/adapter/j;->g:Ljava/util/ArrayList;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    new-instance v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;

    invoke-direct {v7, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->a:Landroid/content/Context;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->b:Landroid/content/Context;

    iput-object v9, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->c:Lcom/oplus/deviceplugin/sdk/ui/adapter/n;

    iput-object v3, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->d:Lcom/oplus/deviceplugin/sdk/presenter/l;

    iput-object v6, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->e:Lcom/oplus/deviceplugin/sdk/ui/adapter/j;

    sget-object v3, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->isMediumFold()Z

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "inflatePanelLayout isMediumFoldDevice="

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v6, "UiAdapter"

    invoke-virtual {v0, v6, v3}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/oplus/deviceplugin/sdk/entity/PanelStyle;->Companion:Lcom/oplus/deviceplugin/sdk/entity/PanelStyle$Companion;

    invoke-interface {v10}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/oplus/deviceplugin/sdk/entity/PanelStyle;

    invoke-virtual {v0, v3}, Lcom/oplus/deviceplugin/sdk/entity/PanelStyle$Companion;->isGenericStyle(Lcom/oplus/deviceplugin/sdk/entity/PanelStyle;)Z

    move-result v0

    if-eqz v0, :cond_147

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d017c

    :goto_142
    invoke-virtual {v0, v1, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    goto :goto_14f

    :cond_147
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d017b

    goto :goto_142

    :goto_14f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->f:Landroid/view/View;

    const v1, 0x7f0a0a81

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->g:Landroidx/constraintlayout/widget/ConstraintLayout;

    const v1, 0x7f0a0936

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->h:Landroid/widget/LinearLayout;

    const v1, 0x7f0a0438

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/COUIRecyclerView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->i:Landroidx/recyclerview/widget/COUIRecyclerView;

    const v1, 0x7f0a051c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->j:Landroid/widget/LinearLayout;

    const v1, 0x7f0a0d7b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->k:Landroid/widget/ImageView;

    const v1, 0x7f0a0b2e

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->l:Landroid/widget/ImageView;

    const v1, 0x7f0a051b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->m:Landroid/widget/TextView;

    const v1, 0x7f0a0a83

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->n:Landroid/widget/TextView;

    const v1, 0x7f0a050c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->o:Landroid/widget/ImageView;

    const v1, 0x7f0a0518

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->p:Landroid/widget/LinearLayout;

    const v1, 0x7f0a0540

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->q:Landroid/widget/ImageView;

    const v1, 0x7f0a0ceb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->r:Landroid/widget/ImageView;

    const v1, 0x7f0a0f1d

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->s:Landroid/widget/ImageView;

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/oplus/deviceplugin/sdk/utils/PlatformUtils;->isBlurEnable(Landroid/content/Context;Landroid/content/res/Resources;)Z

    move-result v0

    iput-boolean v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->t:Z

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/oplus/deviceplugin/sdk/utils/PlatformUtils;->isLightBlurEnable(Landroid/content/Context;Landroid/content/res/Resources;)Z

    move-result v0

    iput-boolean v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->u:Z

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lcom/oplus/deviceplugin/sdk/utils/PlatformUtils;->isGlobalThemeApplied(Landroid/content/res/Resources;)Z

    move-result v0

    iput-boolean v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->v:Z

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->getCustomConfig(Landroid/content/res/Resources;Landroid/content/res/Configuration;)Lcom/oplus/deviceplugin/sdk/entity/CustomConfig;

    move-result-object v0

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->w:Lcom/oplus/deviceplugin/sdk/entity/CustomConfig;

    new-instance v0, Lcom/oplus/deviceplugin/sdk/ui/view/drawable/SmoothViewOutlineProvider;

    invoke-direct {v0}, Landroid/view/ViewOutlineProvider;-><init>()V

    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string/jumbo v3, "qs_personality_shape_type"

    const/4 v4, 0x2

    invoke-static {v5, v3, v4}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->safeGetSettingsSystemIntForUser(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3

    iget-boolean v4, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->t:Z

    invoke-static {v1, v3, v4}, Lcom/oplus/deviceplugin/sdk/utils/PluginUtils;->getClassicSmoothCorner(Landroid/content/res/Resources;IZ)Lcom/oplus/deviceplugin/sdk/entity/SmoothRoundCorner;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/oplus/deviceplugin/sdk/ui/view/drawable/SmoothViewOutlineProvider;->setSmoothCorner(Lcom/oplus/deviceplugin/sdk/entity/SmoothRoundCorner;)V

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->x:Lcom/oplus/deviceplugin/sdk/ui/view/drawable/SmoothViewOutlineProvider;

    new-instance v0, Lcom/oplus/deviceplugin/sdk/ui/panel/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v7, v0, Lcom/oplus/deviceplugin/sdk/ui/panel/d;->a:Lcom/oplus/deviceplugin/sdk/ui/panel/h;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->y:Lcom/oplus/deviceplugin/sdk/ui/panel/d;

    new-instance v0, Lcom/oplus/deviceplugin/sdk/ui/panel/h$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v7, v0, Lcom/oplus/deviceplugin/sdk/ui/panel/h$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/deviceplugin/sdk/ui/panel/h;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/h;->z:Lcom/oplus/deviceplugin/sdk/ui/panel/h$$ExternalSyntheticLambda0;

    iput-object v7, v9, Lcom/oplus/deviceplugin/sdk/ui/adapter/n;->c:Lcom/oplus/deviceplugin/sdk/ui/panel/h;

    invoke-virtual {v7, v2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v7, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    goto/16 :goto_2e4

    :cond_254
    invoke-virtual {v3}, Lcom/oplus/deviceplugin/sdk/entity/PanelBuildInfo;->getHostAbility()Lcom/android/systemui/plugins/qs/IHostAbility;

    move-result-object v0

    new-instance v3, Lcom/oplus/deviceplugin/sdk/presenter/l;

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Lcom/oplus/deviceplugin/sdk/presenter/l;-><init>(Landroid/content/Context;Landroid/content/Context;Lcom/oplus/deviceplugin/sdk/port/a;Lkotlinx/coroutines/CoroutineScope;I)V

    new-instance v5, Lcom/oplus/deviceplugin/sdk/ui/adapter/g;

    invoke-direct {v5, v4, v6, v7, v8}, Lcom/oplus/deviceplugin/sdk/ui/adapter/g;-><init>(Landroid/content/Context;Lcom/oplus/deviceplugin/sdk/port/a;Lkotlinx/coroutines/CoroutineScope;Z)V

    new-instance v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;

    invoke-direct {v7, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->a:Landroid/content/Context;

    iput-object v3, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->b:Lcom/oplus/deviceplugin/sdk/presenter/l;

    iput-object v5, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->c:Lcom/oplus/deviceplugin/sdk/ui/adapter/g;

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->d:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d019e

    invoke-virtual {v0, v1, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->e:Landroid/view/View;

    const v1, 0x7f0a0c08

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->f:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->h:Ljava/util/ArrayList;

    const/4 v0, -0x1

    iput v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->i:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->j:Ljava/util/List;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "WithLabelView"

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->k:Landroid/content/SharedPreferences;

    new-instance v1, Lcom/oplus/deviceplugin/sdk/entity/PanelInfo;

    sget-object v2, Lcom/oplus/deviceplugin/sdk/entity/PanelState;->INIT:Lcom/oplus/deviceplugin/sdk/entity/PanelState;

    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/oplus/deviceplugin/sdk/entity/PanelInfo;-><init>(Lcom/oplus/deviceplugin/sdk/entity/PanelState;Ljava/util/List;)V

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->l:Lcom/oplus/deviceplugin/sdk/entity/PanelInfo;

    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->m:Ljava/util/List;

    invoke-static {}, Lkotlin/collections/CollectionsKt__CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    iput-object v1, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->n:Ljava/util/List;

    iput v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->o:I

    iput-object v2, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->u:Lcom/oplus/deviceplugin/sdk/entity/PanelState;

    new-instance v0, Lcom/oplus/deviceplugin/sdk/ui/panel/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v7, v0, Lcom/oplus/deviceplugin/sdk/ui/panel/j;->a:Lcom/oplus/deviceplugin/sdk/ui/panel/m;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->x:Lcom/oplus/deviceplugin/sdk/ui/panel/j;

    new-instance v0, Lcom/oplus/deviceplugin/sdk/ui/panel/m$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v7, v0, Lcom/oplus/deviceplugin/sdk/ui/panel/m$$ExternalSyntheticLambda0;->f$0:Lcom/oplus/deviceplugin/sdk/ui/panel/m;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    iput-object v0, v7, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->y:Lcom/oplus/deviceplugin/sdk/ui/panel/m$$ExternalSyntheticLambda0;

    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    goto :goto_2e4

    :cond_2de
    :goto_2de
    const-string v1, "createPanel ,parameter is null"

    invoke-virtual {v0, v8, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    move-object v7, p3

    :goto_2e4
    if-eqz v7, :cond_2ea

    invoke-interface {v7}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onCreate()V

    move-object p3, v7

    :cond_2ea
    iput-object p3, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p3, :cond_2f3

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-interface {p3, p1, p0, p2}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onCreatePanel(Landroid/view/ViewGroup;Lcom/android/systemui/plugins/qs/IHostAbility;Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;)Landroid/view/View;

    :cond_2f3
    return-void
.end method

.method public final onDestroy()V
    .registers 5

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    iget-boolean v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isCreated:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "onDestroy, object:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", _isCreated="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SysUiPluginService"

    invoke-virtual {v0, v2, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isCreated:Z

    if-nez v1, :cond_2b

    const-string/jumbo p0, "onDestroy: skip, onCreate not called"

    invoke-virtual {v0, v2, p0}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2b
    iget-object v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_workScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    if-eqz v0, :cond_39

    new-instance v2, Lcom/oplus/deviceplugin/sdk/d;

    invoke-direct {v2, p0, v1}, Lcom/oplus/deviceplugin/sdk/d;-><init>(Lcom/oplus/deviceplugin/sdk/SysUiPluginService;Lkotlin/coroutines/Continuation;)V

    const/4 v3, 0x3

    invoke-static {v0, v1, v1, v2, v3}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;I)Lkotlinx/coroutines/Job;

    :cond_39
    iget-object v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz v0, :cond_40

    invoke-interface {v0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onDestroy()V

    :cond_40
    iput-object v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isCreated:Z

    return-void
.end method

.method public final onEnterEditMode(Z)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onEnterEditMode()V

    :cond_7
    return-void
.end method

.method public final onExitEditMode(Z)V
    .registers 2

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onExitEditMode()V

    :cond_7
    return-void
.end method

.method public final onLayoutChanged()V
    .registers 2

    iget-object v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz v0, :cond_9

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-interface {v0, p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onLayoutChanged(Lcom/android/systemui/plugins/qs/IHostAbility;)V

    :cond_9
    return-void
.end method

.method public final setCusTranslationY(IF)V
    .registers 3

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_7

    invoke-interface {p0, p1, p2}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->setCusTranslationY(IF)V

    :cond_7
    return-void
.end method

.method public setListening(Z)V
    .registers 6

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    iget-boolean v1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    const-string/jumbo v2, "setListening: isListening="

    const-string v3, ", _isSeparateMode="

    invoke-static {v2, v3, p1, v1}, Lcom/android/compose/nestedscroll/PriorityNestedScrollConnection$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;ZZ)Ljava/lang/String;

    move-result-object v1

    const-string v2, "SysUiPluginService"

    invoke-virtual {v0, v2, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    if-nez v0, :cond_17

    return-void

    :cond_17
    iget-object v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_3f

    if-eqz v0, :cond_20

    invoke-interface {v0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onCtrCenterShow()V

    :cond_20
    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_27

    invoke-interface {p1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onResume()V

    :cond_27
    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_30

    iget-object v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-interface {p1, v0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onLayoutChanged(Lcom/android/systemui/plugins/qs/IHostAbility;)V

    :cond_30
    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_39

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-interface {p1, p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onDeviceTitleSwitch(Lcom/android/systemui/plugins/qs/IHostAbility;)V

    :cond_39
    const/4 p0, 0x1

    :goto_3a
    sput-boolean p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->isStopOver:Z

    sput-boolean p0, Lcom/oplus/deviceplugin/sdk/ui/panel/m;->A:Z

    return-void

    :cond_3f
    if-eqz v0, :cond_44

    invoke-interface {v0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onCtrCenterHide()V

    :cond_44
    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_4b

    invoke-interface {p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onPause()V

    :cond_4b
    const/4 p0, 0x0

    goto :goto_3a
.end method

.method public setNewSize(Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/android/systemui/plugins/qs/IDeformation;->setNewSize(Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;)V

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_a

    invoke-interface {p0, p1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->setNewSize(Lcom/android/systemui/plugins/qs/SpanSizeInPlugin;)V

    :cond_a
    return-void
.end method

.method public setQsExpansion(F)V
    .registers 5

    sget-object v0, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->INSTANCE:Lcom/oplus/deviceplugin/sdk/utils/PluginLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "setQsExpansion: expansion = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SysUiPluginService"

    invoke-virtual {v0, v2, v1}, Lcom/oplus/deviceplugin/sdk/utils/PluginLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_isSeparateMode:Z

    if-eqz v0, :cond_1b

    goto :goto_5e

    :cond_1b
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p1, v0

    if-nez v1, :cond_42

    iget p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->lastExpansion:F

    cmpg-float p1, p1, v0

    if-nez p1, :cond_28

    goto :goto_5e

    :cond_28
    iput v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->lastExpansion:F

    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_31

    invoke-interface {p1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onCtrCenterShow()V

    :cond_31
    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_38

    invoke-interface {p1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onResume()V

    :cond_38
    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_5e

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_hostAbility:Lcom/android/systemui/plugins/qs/IHostAbility;

    invoke-interface {p1, p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onLayoutChanged(Lcom/android/systemui/plugins/qs/IHostAbility;)V

    return-void

    :cond_42
    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-nez p1, :cond_5e

    iget p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->lastExpansion:F

    cmpg-float p1, p1, v0

    if-nez p1, :cond_4e

    goto :goto_5e

    :cond_4e
    iput v0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->lastExpansion:F

    iget-object p1, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p1, :cond_57

    invoke-interface {p1}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onCtrCenterHide()V

    :cond_57
    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_5e

    invoke-interface {p0}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->onPause()V

    :cond_5e
    :goto_5e
    return-void
.end method

.method public final updateInnerViewState(IFFF)V
    .registers 5

    iget-object p0, p0, Lcom/oplus/deviceplugin/sdk/SysUiPluginService;->_devicesPanel:Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;

    if-eqz p0, :cond_7

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/oplus/deviceplugin/sdk/port/IPanelLifeCycle;->updateInnerViewState(IFFF)V

    :cond_7
    return-void
.end method

