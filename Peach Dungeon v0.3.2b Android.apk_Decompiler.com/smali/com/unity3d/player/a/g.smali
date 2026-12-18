###### Class com.unity3d.player.a.C0007g (com.unity3d.player.a.g)
.class public final Lcom/unity3d/player/a/g;
.super Landroid/view/SurfaceView;
.source "SourceFile"


# instance fields
.field public a:F

.field public final b:Lcom/unity3d/player/UnityPlayerForActivityOrService;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .registers 3

    .line 20
    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 21
    iput-object p1, p0, Lcom/unity3d/player/a/g;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    return-void
.end method


# virtual methods
.method public final onCapturedPointerEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 77
    iget-object v0, p0, Lcom/unity3d/player/a/g;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 70
    iget v0, p0, Lcom/unity3d/player/a/g;->a:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_e

    .line 72
    iget-object v0, p0, Lcom/unity3d/player/a/g;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public onMeasure(II)V
    .registers 7

    .line 44
    iget v0, p0, Lcom/unity3d/player/a/g;->a:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_b

    .line 46
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onMeasure(II)V

    return-void

    .line 50
    :cond_b
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 51
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    if-lez v0, :cond_39

    if-lez v1, :cond_39

    .line 52
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    const/high16 v3, -0x80000000

    if-ne v2, v3, :cond_39

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    if-eq v2, v3, :cond_26

    goto :goto_39

    :cond_26
    int-to-float p1, v0

    int-to-float p2, v1

    div-float v2, p1, p2

    .line 62
    iget v3, p0, Lcom/unity3d/player/a/g;->a:F

    cmpg-float v2, v2, v3

    if-gez v2, :cond_33

    div-float/2addr p1, v3

    float-to-int v1, p1

    goto :goto_35

    :cond_33
    mul-float/2addr p2, v3

    float-to-int v0, p2

    .line 67
    :goto_35
    invoke-virtual {p0, v0, v1}, Landroid/view/SurfaceView;->setMeasuredDimension(II)V

    return-void

    .line 54
    :cond_39
    :goto_39
    invoke-super {p0, p1, p2}, Landroid/view/SurfaceView;->onMeasure(II)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 70
    iget v0, p0, Lcom/unity3d/player/a/g;->a:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_e

    .line 71
    iget-object v0, p0, Lcom/unity3d/player/a/g;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0, p1}, Lcom/unity3d/player/UnityPlayer;->injectEvent(Landroid/view/InputEvent;)Z

    move-result p1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method
