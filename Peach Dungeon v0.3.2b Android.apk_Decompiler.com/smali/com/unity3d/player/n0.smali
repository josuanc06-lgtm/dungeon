###### Class com.unity3d.player.C0046n0 (com.unity3d.player.n0)
.class public final Lcom/unity3d/player/n0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/IPermissionRequestCallbacks;


# instance fields
.field public final a:J

.field public final synthetic b:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public constructor <init>(JLcom/unity3d/player/UnityPlayer;)V
    .registers 4

    .line 714
    iput-object p3, p0, Lcom/unity3d/player/n0;->b:Lcom/unity3d/player/UnityPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 715
    iput-wide p1, p0, Lcom/unity3d/player/n0;->a:J

    return-void
.end method


# virtual methods
.method public final onPermissionResult([Ljava/lang/String;[I)V
    .registers 6

    .line 721
    array-length p1, p2

    const/4 v0, 0x0

    if-eqz p1, :cond_13

    const/4 v1, 0x1

    if-eq p1, v1, :cond_e

    const/4 p1, 0x6

    .line 730
    const-string p2, "Only a single permission request is supported"

    invoke-static {p1, p2}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    return-void

    .line 727
    :cond_e
    aget p1, p2, v0

    if-ne p1, v1, :cond_13

    move v0, v1

    .line 744
    :cond_13
    iget-wide p1, p0, Lcom/unity3d/player/n0;->a:J

    const-wide/16 v1, 0x0

    cmp-long p1, p1, v1

    if-nez p1, :cond_1c

    return-void

    .line 746
    :cond_1c
    iget-object p1, p0, Lcom/unity3d/player/n0;->b:Lcom/unity3d/player/UnityPlayer;

    new-instance p2, Lcom/unity3d/player/m0;

    invoke-direct {p2, p0, v0}, Lcom/unity3d/player/m0;-><init>(Lcom/unity3d/player/n0;Z)V

    invoke-static {p1, p2}, Lcom/unity3d/player/UnityPlayer;->-$$Nest$minvokeOnMainThread(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/UnityPlayer$b;)V

    return-void
.end method
