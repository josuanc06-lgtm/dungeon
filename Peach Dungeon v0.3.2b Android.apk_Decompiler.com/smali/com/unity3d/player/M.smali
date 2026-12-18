###### Class com.unity3d.player.M (com.unity3d.player.M)
.class public final Lcom/unity3d/player/M;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityAccessibilityDelegate;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityAccessibilityDelegate;)V
    .registers 2

    .line 313
    iput-object p1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public final createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .registers 7

    const/4 v0, -0x1

    if-ne p1, v0, :cond_3a

    .line 327
    iget-object p1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgetb(Lcom/unity3d/player/UnityAccessibilityDelegate;)Landroid/view/SurfaceView;

    move-result-object p1

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 330
    iget-object v0, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {v0}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgetb(Lcom/unity3d/player/UnityAccessibilityDelegate;)Landroid/view/SurfaceView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 332
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_20

    .line 334
    check-cast v0, Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    .line 337
    :cond_20
    invoke-static {}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$smgetRootNodeIds()[I

    move-result-object v0

    if-nez v0, :cond_27

    goto :goto_39

    .line 344
    :cond_27
    array-length v1, v0

    const/4 v2, 0x0

    :goto_29
    if-ge v2, v1, :cond_39

    aget v3, v0, v2

    .line 346
    iget-object v4, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {v4}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgetb(Lcom/unity3d/player/UnityAccessibilityDelegate;)Landroid/view/SurfaceView;

    move-result-object v4

    invoke-virtual {p1, v4, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_39
    :goto_39
    return-object p1

    .line 354
    :cond_3a
    invoke-static {}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain()Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 356
    iget-object v1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {v1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgetb(Lcom/unity3d/player/UnityAccessibilityDelegate;)Landroid/view/SurfaceView;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$smpopulateNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;ILandroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_4c

    const/4 p1, 0x0

    return-object p1

    :cond_4c
    return-object v0
.end method

.method public final performAction(IILandroid/os/Bundle;)Z
    .registers 6

    const/16 p3, 0x40

    if-ne p2, p3, :cond_e

    .line 369
    iget-object p2, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    const p3, 0x8000

    invoke-virtual {p2, p1, p3}, Lcom/unity3d/player/UnityAccessibilityDelegate;->sendEventForVirtualViewId(II)Z

    move-result p1

    return p1

    :cond_e
    const/16 p3, 0x80

    if-ne p2, p3, :cond_1b

    .line 375
    iget-object p2, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    const/high16 p3, 0x10000

    invoke-virtual {p2, p1, p3}, Lcom/unity3d/player/UnityAccessibilityDelegate;->sendEventForVirtualViewId(II)Z

    move-result p1

    return p1

    :cond_1b
    const/16 p3, 0x10

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, p3, :cond_40

    .line 381
    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$smisNodeInvokable(I)Z

    move-result p2

    if-nez p2, :cond_28

    return v0

    .line 386
    :cond_28
    new-instance p2, Lcom/unity3d/player/I;

    iget-object p3, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p3}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object p3

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p2, p0, p3, p1}, Lcom/unity3d/player/I;-><init>(Lcom/unity3d/player/M;Lcom/unity3d/player/UnityPlayer;I)V

    .line 398
    iget-object p1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return v1

    :cond_40
    const/16 p3, 0x1000

    if-eq p2, p3, :cond_48

    const/16 p3, 0x2000

    if-ne p2, p3, :cond_84

    .line 406
    :cond_48
    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$smisNodeSlider(I)Z

    move-result p3

    if-eqz p3, :cond_66

    .line 408
    new-instance p3, Lcom/unity3d/player/J;

    iget-object v0, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {v0}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, p0, v0, p2, p1}, Lcom/unity3d/player/J;-><init>(Lcom/unity3d/player/M;Lcom/unity3d/player/UnityPlayer;II)V

    .line 427
    iget-object p1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return v1

    .line 432
    :cond_66
    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$smisNodeScrollable(I)Z

    move-result p3

    if-eqz p3, :cond_84

    .line 434
    new-instance p3, Lcom/unity3d/player/K;

    iget-object v0, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {v0}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, v0, p1, p2}, Lcom/unity3d/player/K;-><init>(Lcom/unity3d/player/UnityPlayer;II)V

    .line 442
    iget-object p1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return v1

    :cond_84
    const/high16 p3, 0x100000

    if-ne p2, p3, :cond_a7

    .line 450
    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$smisNodeDismissable(I)Z

    move-result p2

    if-nez p2, :cond_8f

    return v0

    .line 455
    :cond_8f
    new-instance p2, Lcom/unity3d/player/L;

    iget-object p3, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p3}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object p3

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p2, p3, p1}, Lcom/unity3d/player/L;-><init>(Lcom/unity3d/player/UnityPlayer;I)V

    .line 463
    iget-object p1, p0, Lcom/unity3d/player/M;->a:Lcom/unity3d/player/UnityAccessibilityDelegate;

    invoke-static {p1}, Lcom/unity3d/player/UnityAccessibilityDelegate;->-$$Nest$fgeta(Lcom/unity3d/player/UnityAccessibilityDelegate;)Lcom/unity3d/player/UnityPlayer;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->invokeOnMainThread(Ljava/lang/Runnable;)V

    return v1

    :cond_a7
    return v0
.end method
