###### Class com.unity3d.player.C0051q (com.unity3d.player.q)
.class public final Lcom/unity3d/player/q;
.super Lcom/unity3d/player/a/x;
.source "SourceFile"


# instance fields
.field public d:Lcom/unity3d/player/a/e;

.field public final e:Landroid/window/OnBackInvokedDispatcher;

.field public final f:I


# direct methods
.method public constructor <init>(Landroid/window/OnBackInvokedDispatcher;ILjava/lang/Runnable;)V
    .registers 4

    .line 21
    invoke-direct {p0, p3}, Lcom/unity3d/player/a/x;-><init>(Ljava/lang/Runnable;)V

    const/4 p3, 0x0

    .line 15
    iput-object p3, p0, Lcom/unity3d/player/q;->d:Lcom/unity3d/player/a/e;

    .line 22
    iput p2, p0, Lcom/unity3d/player/q;->f:I

    .line 23
    iput-object p1, p0, Lcom/unity3d/player/q;->e:Landroid/window/OnBackInvokedDispatcher;

    return-void
.end method

.method public static a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/a/x;
    .registers 4

    .line 29
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    if-eqz v0, :cond_16

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_c

    instance-of v0, p0, Landroid/app/Dialog;

    if-eqz v0, :cond_16

    .line 37
    :cond_c
    invoke-static {p0}, Lcom/unity3d/player/a/f;->a(Ljava/lang/Object;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    .line 38
    new-instance v0, Lcom/unity3d/player/q;

    invoke-direct {v0, p0, p1, p2}, Lcom/unity3d/player/q;-><init>(Landroid/window/OnBackInvokedDispatcher;ILjava/lang/Runnable;)V

    goto :goto_1b

    .line 42
    :cond_16
    new-instance v0, Lcom/unity3d/player/a/x;

    invoke-direct {v0, p2}, Lcom/unity3d/player/a/x;-><init>(Ljava/lang/Runnable;)V

    .line 50
    :goto_1b
    invoke-virtual {v0}, Lcom/unity3d/player/a/x;->registerOnBackPressedCallback()V

    return-object v0
.end method


# virtual methods
.method public registerOnBackPressedCallback()V
    .registers 4

    .line 48
    iget-object v0, p0, Lcom/unity3d/player/a/x;->a:Lcom/unity3d/player/a/w;

    if-eqz v0, :cond_5

    goto :goto_1c

    .line 60
    :cond_5
    invoke-super {p0}, Lcom/unity3d/player/a/x;->registerOnBackPressedCallback()V

    .line 62
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    if-eqz v0, :cond_1c

    .line 64
    iget-object v0, p0, Lcom/unity3d/player/a/x;->a:Lcom/unity3d/player/a/w;

    .line 110
    new-instance v1, Lcom/unity3d/player/a/e;

    invoke-direct {v1, v0}, Lcom/unity3d/player/a/e;-><init>(Lcom/unity3d/player/a/w;)V

    .line 64
    iput-object v1, p0, Lcom/unity3d/player/q;->d:Lcom/unity3d/player/a/e;

    .line 65
    iget-object v0, p0, Lcom/unity3d/player/q;->e:Landroid/window/OnBackInvokedDispatcher;

    iget v2, p0, Lcom/unity3d/player/q;->f:I

    invoke-static {v0, v2, v1}, Lcom/unity3d/player/a/f;->a(Landroid/window/OnBackInvokedDispatcher;ILcom/unity3d/player/a/e;)V

    :cond_1c
    :goto_1c
    return-void
.end method

.method public unregisterOnBackPressedCallback()V
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/unity3d/player/a/x;->a:Lcom/unity3d/player/a/w;

    if-eqz v0, :cond_15

    .line 75
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->TIRAMISU_SUPPORT:Z

    if-eqz v0, :cond_12

    .line 77
    iget-object v0, p0, Lcom/unity3d/player/q;->e:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/unity3d/player/q;->d:Lcom/unity3d/player/a/e;

    invoke-static {v0, v1}, Lcom/unity3d/player/a/f;->a(Landroid/window/OnBackInvokedDispatcher;Lcom/unity3d/player/a/e;)V

    const/4 v0, 0x0

    .line 78
    iput-object v0, p0, Lcom/unity3d/player/q;->d:Lcom/unity3d/player/a/e;

    .line 80
    :cond_12
    invoke-super {p0}, Lcom/unity3d/player/a/x;->unregisterOnBackPressedCallback()V

    :cond_15
    return-void
.end method
