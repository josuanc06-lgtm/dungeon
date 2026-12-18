###### Class com.unity3d.player.C0064w0 (com.unity3d.player.w0)
.class public final Lcom/unity3d/player/w0;
.super Lcom/unity3d/player/UnityPlayer$b;
.source "SourceFile"


# instance fields
.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I

.field public final synthetic e:Lcom/unity3d/player/UnityPlayerForActivityOrService;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;ZLjava/lang/String;I)V
    .registers 5

    .line 544
    iput-object p1, p0, Lcom/unity3d/player/w0;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iput-boolean p2, p0, Lcom/unity3d/player/w0;->b:Z

    iput-object p3, p0, Lcom/unity3d/player/w0;->c:Ljava/lang/String;

    iput p4, p0, Lcom/unity3d/player/w0;->d:I

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer$b;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    .line 546
    iget-boolean v0, p0, Lcom/unity3d/player/w0;->b:Z

    if-eqz v0, :cond_a

    .line 548
    iget-object v0, p0, Lcom/unity3d/player/w0;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mnativeSoftInputCanceled(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    goto :goto_13

    .line 550
    :cond_a
    iget-object v0, p0, Lcom/unity3d/player/w0;->c:Ljava/lang/String;

    if-eqz v0, :cond_13

    .line 552
    iget-object v1, p0, Lcom/unity3d/player/w0;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v1, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mnativeSetInputString(Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;)V

    .line 555
    :cond_13
    :goto_13
    iget v0, p0, Lcom/unity3d/player/w0;->d:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    .line 556
    iget-object v0, p0, Lcom/unity3d/player/w0;->e:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mnativeSoftInputClosed(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    :cond_1d
    return-void
.end method
