###### Class com.unity3d.player.L0 (com.unity3d.player.L0)
.class public final Lcom/unity3d/player/L0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/M0;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/M0;)V
    .registers 2

    .line 376
    iput-object p1, p0, Lcom/unity3d/player/L0;->a:Lcom/unity3d/player/M0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    .line 379
    iget-object v0, p0, Lcom/unity3d/player/L0;->a:Lcom/unity3d/player/M0;

    iget-object v0, v0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mnativeSoftInputLostFocus(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    .line 380
    iget-object v0, p0, Lcom/unity3d/player/L0;->a:Lcom/unity3d/player/M0;

    iget-object v0, v0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    return-void
.end method
