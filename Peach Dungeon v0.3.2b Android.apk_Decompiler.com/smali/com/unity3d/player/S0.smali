###### Class com.unity3d.player.S0 (com.unity3d.player.S0)
.class public final Lcom/unity3d/player/S0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/VideoPlayer;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/VideoPlayer;)V
    .registers 2

    .line 137
    iput-object p1, p0, Lcom/unity3d/player/S0;->a:Lcom/unity3d/player/VideoPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 138
    iget-object v0, p0, Lcom/unity3d/player/S0;->a:Lcom/unity3d/player/VideoPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/VideoPlayer;->destroyPlayer()V

    .line 139
    iget-object v0, p0, Lcom/unity3d/player/S0;->a:Lcom/unity3d/player/VideoPlayer;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/unity3d/player/VideoPlayer;->-$$Nest$mchangeState(Lcom/unity3d/player/VideoPlayer;I)V

    return-void
.end method
