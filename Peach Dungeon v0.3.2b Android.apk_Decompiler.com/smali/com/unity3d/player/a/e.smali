###### Class com.unity3d.player.a.C0005e (com.unity3d.player.a.e)
.class public final Lcom/unity3d/player/a/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/a/w;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/a/w;)V
    .registers 2

    .line 111
    iput-object p1, p0, Lcom/unity3d/player/a/e;->a:Lcom/unity3d/player/a/w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .registers 2

    .line 114
    iget-object v0, p0, Lcom/unity3d/player/a/e;->a:Lcom/unity3d/player/a/w;

    .line 74
    iget-object v0, v0, Lcom/unity3d/player/a/w;->a:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    .line 75
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_9
    return-void
.end method
