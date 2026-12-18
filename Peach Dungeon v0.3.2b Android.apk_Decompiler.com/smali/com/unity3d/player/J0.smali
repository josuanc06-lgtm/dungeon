###### Class com.unity3d.player.J0 (com.unity3d.player.J0)
.class public final Lcom/unity3d/player/J0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityPlayerForActivityOrService;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .registers 2

    .line 317
    iput-object p1, p0, Lcom/unity3d/player/J0;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 320
    iget-object v0, p0, Lcom/unity3d/player/J0;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getView()Lcom/unity3d/player/T;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 137
    iget-object v1, v0, Lcom/unity3d/player/T;->c:Lcom/unity3d/player/a/C;

    iget-object v2, v0, Lcom/unity3d/player/T;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v2}, Lcom/unity3d/player/UnityPlayer;->getFrameLayout()Landroid/widget/FrameLayout;

    move-result-object v2

    .line 126
    iget-object v3, v1, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/a/B;

    if-eqz v3, :cond_1f

    .line 128
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_1f

    .line 130
    iget-object v1, v1, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/a/B;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 138
    :cond_1f
    iget-object v0, v0, Lcom/unity3d/player/T;->c:Lcom/unity3d/player/a/C;

    const/4 v1, 0x0

    .line 109
    iput-object v1, v0, Lcom/unity3d/player/a/C;->b:Lcom/unity3d/player/a/B;

    :cond_24
    return-void
.end method
