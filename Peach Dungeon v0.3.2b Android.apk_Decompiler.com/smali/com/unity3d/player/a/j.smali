###### Class com.unity3d.player.a.C0010j (com.unity3d.player.a.j)
.class public final Lcom/unity3d/player/a/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/media/AudioManager;

.field public c:Lcom/unity3d/player/a/h;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/unity3d/player/a/j;->a:Landroid/content/Context;

    .line 61
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/unity3d/player/a/j;->b:Landroid/media/AudioManager;

    return-void
.end method
