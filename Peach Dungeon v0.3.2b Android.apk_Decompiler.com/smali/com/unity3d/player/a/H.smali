###### Class com.unity3d.player.a.H (com.unity3d.player.a.H)
.class public final Lcom/unity3d/player/a/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/C;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/C;)V
    .registers 2

    .line 318
    iput-object p1, p0, Lcom/unity3d/player/a/H;->a:Lcom/unity3d/player/C;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    .line 322
    iget-object p1, p0, Lcom/unity3d/player/a/H;->a:Lcom/unity3d/player/C;

    invoke-virtual {p1}, Lcom/unity3d/player/w;->invokeOnClose()V

    return-void
.end method
