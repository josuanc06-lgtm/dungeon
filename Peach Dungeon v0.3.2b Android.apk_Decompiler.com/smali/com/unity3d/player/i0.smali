###### Class com.unity3d.player.RunnableC0036i0 (com.unity3d.player.i0)
.class public final Lcom/unity3d/player/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .registers 2

    .line 1101
    iput-object p1, p0, Lcom/unity3d/player/i0;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 1103
    iget-object v0, p0, Lcom/unity3d/player/i0;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayer;->-$$Nest$mnativeIsAutorotationOn(Lcom/unity3d/player/UnityPlayer;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/unity3d/player/i0;->a:Lcom/unity3d/player/UnityPlayer;

    iget-object v1, v0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz v1, :cond_15

    .line 1105
    invoke-static {v0}, Lcom/unity3d/player/UnityPlayer;->-$$Nest$fgetmInitialScreenOrientation(Lcom/unity3d/player/UnityPlayer;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    :cond_15
    return-void
.end method
