###### Class com.unity3d.player.X0 (com.unity3d.player.X0)
.class public final Lcom/unity3d/player/X0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic e:Z

.field public final synthetic f:J

.field public final synthetic g:J

.field public final synthetic h:Lcom/unity3d/player/b1;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/b1;Ljava/lang/String;IIIZJJ)V
    .registers 11

    .line 43
    iput-object p1, p0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    iput-object p2, p0, Lcom/unity3d/player/X0;->a:Ljava/lang/String;

    iput p3, p0, Lcom/unity3d/player/X0;->b:I

    iput p4, p0, Lcom/unity3d/player/X0;->c:I

    iput p5, p0, Lcom/unity3d/player/X0;->d:I

    iput-boolean p6, p0, Lcom/unity3d/player/X0;->e:Z

    iput-wide p7, p0, Lcom/unity3d/player/X0;->f:J

    iput-wide p9, p0, Lcom/unity3d/player/X0;->g:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    .line 45
    iget-object v0, p0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    iget-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v1, :cond_17

    const/4 v0, 0x5

    .line 48
    const-string v1, "Video already playing"

    invoke-static {v0, v1}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    .line 49
    iget-object v0, p0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    const/4 v1, 0x2

    iput v1, v0, Lcom/unity3d/player/b1;->g:I

    .line 50
    iget-object v0, v0, Lcom/unity3d/player/b1;->d:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    .line 57
    :cond_17
    new-instance v1, Lcom/unity3d/player/VideoPlayer;

    iget-object v2, p0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    move-object v3, v2

    iget-object v2, v3, Lcom/unity3d/player/b1;->b:Landroid/content/Context;

    iget-object v3, v3, Lcom/unity3d/player/b1;->a:Lcom/unity3d/player/UnityPlayer;

    iget-object v4, p0, Lcom/unity3d/player/X0;->a:Ljava/lang/String;

    iget v5, p0, Lcom/unity3d/player/X0;->b:I

    iget v6, p0, Lcom/unity3d/player/X0;->c:I

    iget v7, p0, Lcom/unity3d/player/X0;->d:I

    iget-boolean v8, p0, Lcom/unity3d/player/X0;->e:Z

    iget-wide v9, p0, Lcom/unity3d/player/X0;->f:J

    iget-wide v11, p0, Lcom/unity3d/player/X0;->g:J

    new-instance v13, Lcom/unity3d/player/W0;

    invoke-direct {v13, p0}, Lcom/unity3d/player/W0;-><init>(Lcom/unity3d/player/X0;)V

    invoke-direct/range {v1 .. v13}, Lcom/unity3d/player/VideoPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;Ljava/lang/String;IIIZJJLcom/unity3d/player/T0;)V

    iput-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    .line 76
    iget-object v0, p0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    iget-object v1, v0, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    if-eqz v1, :cond_4e

    .line 78
    iget-object v0, v0, Lcom/unity3d/player/b1;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 79
    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 80
    iget-object v1, p0, Lcom/unity3d/player/X0;->h:Lcom/unity3d/player/b1;

    iget-object v1, v1, Lcom/unity3d/player/b1;->f:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_4e
    return-void
.end method
