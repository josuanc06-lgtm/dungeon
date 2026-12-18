###### Class com.unity3d.player.U (com.unity3d.player.U)
.class public final Lcom/unity3d/player/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/W;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/W;)V
    .registers 2

    .line 40
    iput-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .registers 8

    .line 58
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/16 v2, 0x8dd

    if-eq v0, v2, :cond_8

    return v1

    .line 61
    :cond_8
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/unity3d/player/V;

    .line 62
    sget-object v0, Lcom/unity3d/player/V;->h:Lcom/unity3d/player/V;

    const/4 v3, 0x1

    if-ne p1, v0, :cond_7f

    .line 64
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget v1, p1, Lcom/unity3d/player/W;->g:I

    sub-int/2addr v1, v3

    iput v1, p1, Lcom/unity3d/player/W;->g:I

    .line 65
    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->executeMainThreadJobs()V

    .line 67
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-boolean v1, p1, Lcom/unity3d/player/W;->d:Z

    if-nez v1, :cond_24

    return v3

    .line 72
    :cond_24
    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getHaveAndroidWindowSupport()Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-boolean p1, p1, Lcom/unity3d/player/W;->e:Z

    if-nez p1, :cond_33

    return v3

    .line 75
    :cond_33
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget v1, p1, Lcom/unity3d/player/W;->j:I

    if-ltz v1, :cond_62

    if-nez v1, :cond_5b

    .line 79
    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->getSplashEnabled()Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 81
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->disableStaticSplashScreen()V

    .line 84
    :cond_4a
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->shouldReportFullyDrawn()Z

    move-result p1

    if-eqz p1, :cond_5b

    .line 86
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->reportFullyDrawn()V

    .line 90
    :cond_5b
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget v1, p1, Lcom/unity3d/player/W;->j:I

    sub-int/2addr v1, v3

    iput v1, p1, Lcom/unity3d/player/W;->j:I

    .line 93
    :cond_62
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_10b

    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeRender()Z

    move-result p1

    if-nez p1, :cond_10b

    .line 94
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayer;->finish()V

    goto/16 :goto_10b

    .line 96
    :cond_7f
    sget-object v4, Lcom/unity3d/player/V;->c:Lcom/unity3d/player/V;

    if-ne p1, v4, :cond_8c

    .line 98
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->quit()V

    goto/16 :goto_10b

    .line 100
    :cond_8c
    sget-object v4, Lcom/unity3d/player/V;->b:Lcom/unity3d/player/V;

    if-ne p1, v4, :cond_96

    .line 102
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iput-boolean v3, p1, Lcom/unity3d/player/W;->d:Z

    goto/16 :goto_10b

    .line 104
    :cond_96
    sget-object v4, Lcom/unity3d/player/V;->a:Lcom/unity3d/player/V;

    if-ne p1, v4, :cond_a0

    .line 106
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iput-boolean v1, p1, Lcom/unity3d/player/W;->d:Z

    goto/16 :goto_10b

    .line 108
    :cond_a0
    sget-object v4, Lcom/unity3d/player/V;->d:Lcom/unity3d/player/V;

    if-ne p1, v4, :cond_a9

    .line 110
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iput-boolean v1, p1, Lcom/unity3d/player/W;->e:Z

    goto :goto_10b

    .line 112
    :cond_a9
    sget-object v4, Lcom/unity3d/player/V;->e:Lcom/unity3d/player/V;

    const/4 v5, 0x3

    if-ne p1, v4, :cond_d0

    .line 114
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iput-boolean v3, p1, Lcom/unity3d/player/W;->e:Z

    .line 49
    iget v1, p1, Lcom/unity3d/player/W;->f:I

    if-ne v1, v5, :cond_10b

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getHaveAndroidWindowSupport()Z

    move-result p1

    if-eqz p1, :cond_c4

    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-boolean p1, p1, Lcom/unity3d/player/W;->e:Z

    if-eqz p1, :cond_10b

    .line 51
    :cond_c4
    :goto_c4
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, v3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeFocusChanged(Z)V

    .line 52
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iput v3, p1, Lcom/unity3d/player/W;->f:I

    goto :goto_10b

    .line 117
    :cond_d0
    sget-object v4, Lcom/unity3d/player/V;->f:Lcom/unity3d/player/V;

    if-ne p1, v4, :cond_e5

    .line 119
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget v4, p1, Lcom/unity3d/player/W;->f:I

    if-ne v4, v3, :cond_df

    .line 120
    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeFocusChanged(Z)V

    .line 122
    :cond_df
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    const/4 v1, 0x2

    iput v1, p1, Lcom/unity3d/player/W;->f:I

    goto :goto_10b

    .line 124
    :cond_e5
    sget-object v1, Lcom/unity3d/player/V;->g:Lcom/unity3d/player/V;

    if-ne p1, v1, :cond_fc

    .line 126
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iput v5, p1, Lcom/unity3d/player/W;->f:I

    .line 49
    iget-object p1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->getHaveAndroidWindowSupport()Z

    move-result p1

    if-eqz p1, :cond_c4

    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-boolean p1, p1, Lcom/unity3d/player/W;->e:Z

    if-eqz p1, :cond_10b

    goto :goto_c4

    .line 129
    :cond_fc
    sget-object v1, Lcom/unity3d/player/V;->i:Lcom/unity3d/player/V;

    if-ne p1, v1, :cond_10b

    .line 131
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-object v1, p1, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iget v4, p1, Lcom/unity3d/player/W;->h:I

    iget p1, p1, Lcom/unity3d/player/W;->i:I

    invoke-virtual {v1, v4, p1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->nativeOrientationChanged(II)V

    .line 136
    :cond_10b
    :goto_10b
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget-boolean v1, p1, Lcom/unity3d/player/W;->d:Z

    if-eqz v1, :cond_125

    iget v1, p1, Lcom/unity3d/player/W;->g:I

    if-gtz v1, :cond_125

    .line 138
    iget-object p1, p1, Lcom/unity3d/player/W;->c:Landroid/os/Handler;

    invoke-static {p1, v2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    .line 139
    iget-object p1, p0, Lcom/unity3d/player/U;->a:Lcom/unity3d/player/W;

    iget v0, p1, Lcom/unity3d/player/W;->g:I

    add-int/2addr v0, v3

    iput v0, p1, Lcom/unity3d/player/W;->g:I

    :cond_125
    return v3
.end method
