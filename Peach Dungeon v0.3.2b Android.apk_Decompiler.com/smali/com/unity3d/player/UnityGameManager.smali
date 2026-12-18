###### Class com.unity3d.player.UnityGameManager (com.unity3d.player.UnityGameManager)
.class public Lcom/unity3d/player/UnityGameManager;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static mGameManager:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getGameManager(Landroid/content/Context;)Ljava/lang/Object;
    .registers 4

    .line 14
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->SNOW_CONE_SUPPORT:Z

    const/4 v1, 0x0

    const/4 v2, 0x6

    if-nez v0, :cond_c

    .line 16
    const-string p0, "getGameManager: API level not supported. API level 31 is required."

    invoke-static {v2, p0}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    return-object v1

    .line 20
    :cond_c
    sget-object v0, Lcom/unity3d/player/UnityGameManager;->mGameManager:Ljava/lang/Object;

    if-eqz v0, :cond_11

    return-object v0

    :cond_11
    if-nez p0, :cond_19

    .line 27
    const-string p0, "UnityGame: Request for GameManager supplied with null context."

    invoke-static {v2, p0}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    return-object v1

    .line 31
    :cond_19
    const-class v0, Landroid/app/GameManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    sput-object p0, Lcom/unity3d/player/UnityGameManager;->mGameManager:Ljava/lang/Object;

    return-object p0
.end method

.method public static getGameMode(Landroid/content/Context;)I
    .registers 4

    .line 37
    sget-boolean v0, Lcom/unity3d/player/PlatformSupport;->SNOW_CONE_SUPPORT:Z

    const/4 v1, 0x0

    const/4 v2, 0x6

    if-nez v0, :cond_c

    .line 39
    const-string p0, "getGameMode: API level not supported. API level 31 is required."

    invoke-static {v2, p0}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    return v1

    .line 43
    :cond_c
    invoke-static {p0}, Lcom/unity3d/player/UnityGameManager;->getGameManager(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/GameManager;

    if-nez p0, :cond_1a

    .line 46
    const-string p0, "UnityGame: GameManager not available."

    invoke-static {v2, p0}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    return v1

    .line 50
    :cond_1a
    invoke-virtual {p0}, Landroid/app/GameManager;->getGameMode()I

    move-result p0

    return p0
.end method
