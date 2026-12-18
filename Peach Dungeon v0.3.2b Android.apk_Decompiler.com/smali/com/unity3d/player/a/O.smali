###### Class com.unity3d.player.a.O (com.unity3d.player.a.O)
.class public final Lcom/unity3d/player/a/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/a/Q;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/a/Q;)V
    .registers 2

    .line 22
    iput-object p1, p0, Lcom/unity3d/player/a/O;->a:Lcom/unity3d/player/a/Q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/unity3d/player/a/O;->a:Lcom/unity3d/player/a/Q;

    iget-object v0, v0, Lcom/unity3d/player/a/Q;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayer;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestPointerCapture()V

    return-void
.end method
