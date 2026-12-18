###### Class com.unity3d.player.Z0 (com.unity3d.player.Z0)
.class public final Lcom/unity3d/player/Z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/b1;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/b1;)V
    .registers 2

    .line 103
    iput-object p1, p0, Lcom/unity3d/player/Z0;->a:Lcom/unity3d/player/b1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 105
    iget-object v0, p0, Lcom/unity3d/player/Z0;->a:Lcom/unity3d/player/b1;

    iget-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v1, :cond_15

    .line 107
    iget-object v0, v0, Lcom/unity3d/player/b1;->a:Lcom/unity3d/player/UnityPlayer;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/unity3d/player/UnityPlayer;->addViewToPlayer(Landroid/view/View;Z)Z

    .line 108
    iget-object v0, p0, Lcom/unity3d/player/Z0;->a:Lcom/unity3d/player/b1;

    iput-boolean v2, v0, Lcom/unity3d/player/b1;->i:Z

    .line 109
    iget-object v0, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_15
    return-void
.end method
