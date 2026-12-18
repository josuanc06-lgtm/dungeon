###### Class com.unity3d.player.V0 (com.unity3d.player.V0)
.class public final Lcom/unity3d/player/V0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/W0;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/W0;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lcom/unity3d/player/V0;->a:Lcom/unity3d/player/W0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 67
    iget-object v0, p0, Lcom/unity3d/player/V0;->a:Lcom/unity3d/player/W0;

    iget-object v0, v0, Lcom/unity3d/player/W0;->a:Lcom/unity3d/player/X0;

    iget-object v0, v0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    .line 126
    iget-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v1, :cond_21

    .line 128
    iget-object v2, v0, Lcom/unity3d/player/b1;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v2, v1}, Lcom/unity3d/player/UnityPlayer;->removeViewFromPlayer(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 129
    iput-boolean v1, v0, Lcom/unity3d/player/b1;->i:Z

    .line 130
    iget-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v1}, Lcom/unity3d/player/VideoPlayer;->destroyPlayer()V

    const/4 v1, 0x0

    .line 131
    iput-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    .line 132
    iget-object v0, v0, Lcom/unity3d/player/b1;->c:Lcom/unity3d/player/h0;

    if-eqz v0, :cond_21

    .line 133
    invoke-virtual {v0}, Lcom/unity3d/player/h0;->a()V

    .line 68
    :cond_21
    iget-object v0, p0, Lcom/unity3d/player/V0;->a:Lcom/unity3d/player/W0;

    iget-object v0, v0, Lcom/unity3d/player/W0;->a:Lcom/unity3d/player/X0;

    iget-object v0, v0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    iget-object v0, v0, Lcom/unity3d/player/b1;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->onResume()V

    return-void
.end method
