###### Class com.unity3d.player.a.C0016p (com.unity3d.player.a.p)
.class public final Lcom/unity3d/player/a/p;
.super Landroid/widget/FrameLayout;
.source "SourceFile"


# instance fields
.field public final a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final b:Lcom/unity3d/player/T;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .registers 3

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 16
    iput-object p2, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    .line 17
    new-instance p1, Lcom/unity3d/player/T;

    invoke-direct {p1, p2}, Lcom/unity3d/player/T;-><init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    iput-object p1, p0, Lcom/unity3d/player/a/p;->b:Lcom/unity3d/player/T;

    .line 18
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 31
    iget-object v0, p0, Lcom/unity3d/player/a/p;->b:Lcom/unity3d/player/T;

    .line 132
    iget-object v0, v0, Lcom/unity3d/player/T;->a:Lcom/unity3d/player/a/g;

    if-eqz v0, :cond_f

    .line 70
    iget v0, v0, Lcom/unity3d/player/a/g;->a:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    const/4 p1, 0x0

    return p1

    .line 31
    :cond_f
    iget-object v0, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 3

    .line 27
    iget-object p1, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .registers 3

    .line 29
    iget-object p1, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyMultiple(IILandroid/view/KeyEvent;)Z
    .registers 4

    .line 28
    iget-object p1, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, p3}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 3

    .line 26
    iget-object p1, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, p2}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 30
    iget-object v0, p0, Lcom/unity3d/player/a/p;->b:Lcom/unity3d/player/T;

    .line 132
    iget-object v0, v0, Lcom/unity3d/player/T;->a:Lcom/unity3d/player/a/g;

    if-eqz v0, :cond_f

    .line 70
    iget v0, v0, Lcom/unity3d/player/a/g;->a:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_f

    const/4 p1, 0x0

    return p1

    .line 30
    :cond_f
    iget-object v0, p0, Lcom/unity3d/player/a/p;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method
