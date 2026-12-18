###### Class com.unity3d.player.M0 (com.unity3d.player.M0)
.class public final Lcom/unity3d/player/M0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:Z

.field public final synthetic e:Z

.field public final synthetic f:Z

.field public final synthetic g:Z

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:I

.field public final synthetic j:Z

.field public final synthetic k:Z

.field public final synthetic l:Ljava/util/concurrent/Semaphore;

.field public final synthetic m:Lcom/unity3d/player/UnityPlayerForActivityOrService;


# direct methods
.method public constructor <init>(Lcom/unity3d/player/UnityPlayerForActivityOrService;Lcom/unity3d/player/UnityPlayerForActivityOrService;Ljava/lang/String;IZZZZLjava/lang/String;IZZLjava/util/concurrent/Semaphore;)V
    .registers 14

    .line 364
    iput-object p1, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iput-object p2, p0, Lcom/unity3d/player/M0;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iput-object p3, p0, Lcom/unity3d/player/M0;->b:Ljava/lang/String;

    iput p4, p0, Lcom/unity3d/player/M0;->c:I

    iput-boolean p5, p0, Lcom/unity3d/player/M0;->d:Z

    iput-boolean p6, p0, Lcom/unity3d/player/M0;->e:Z

    iput-boolean p7, p0, Lcom/unity3d/player/M0;->f:Z

    iput-boolean p8, p0, Lcom/unity3d/player/M0;->g:Z

    iput-object p9, p0, Lcom/unity3d/player/M0;->h:Ljava/lang/String;

    iput p10, p0, Lcom/unity3d/player/M0;->i:I

    iput-boolean p11, p0, Lcom/unity3d/player/M0;->j:Z

    iput-boolean p12, p0, Lcom/unity3d/player/M0;->k:Z

    iput-object p13, p0, Lcom/unity3d/player/M0;->l:Ljava/util/concurrent/Semaphore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    .line 369
    const-string v1, "Exception when opening Softinput "

    const/4 v2, 0x6

    :try_start_3
    iget-object v0, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/r;

    move-result-object v3

    if-eqz v3, :cond_e

    .line 371
    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mdismissSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    .line 373
    :cond_e
    iget-object v0, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {}, Lcom/unity3d/player/SoftInputProvider;->a()I

    move-result v3

    iget-object v4, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    iget-object v4, v4, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/unity3d/player/M0;->a:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    .line 42
    invoke-static {v3}, Lcom/unity3d/player/a/k;->a(I)I

    move-result v3

    const/4 v6, 0x2

    if-eq v3, v6, :cond_31

    const/4 v6, 0x3

    if-eq v3, v6, :cond_2a

    .line 51
    new-instance v3, Lcom/unity3d/player/C;

    invoke-direct {v3, v4, v5}, Lcom/unity3d/player/C;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    goto :goto_36

    .line 48
    :cond_2a
    const-string v3, "When using URS, all soft input events are forwarded to the client. This code path should not be used."

    invoke-static {v2, v3}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V

    const/4 v3, 0x0

    goto :goto_36

    .line 45
    :cond_31
    new-instance v3, Lcom/unity3d/player/B;

    invoke-direct {v3, v4, v5}, Lcom/unity3d/player/B;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V

    .line 373
    :goto_36
    invoke-static {v0, v3}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fputmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;Lcom/unity3d/player/a/r;)V

    .line 374
    iget-object v0, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/r;

    move-result-object v3

    iget-object v4, p0, Lcom/unity3d/player/M0;->b:Ljava/lang/String;

    iget v5, p0, Lcom/unity3d/player/M0;->c:I

    iget-boolean v6, p0, Lcom/unity3d/player/M0;->d:Z

    iget-boolean v7, p0, Lcom/unity3d/player/M0;->e:Z

    iget-boolean v8, p0, Lcom/unity3d/player/M0;->f:Z

    iget-boolean v9, p0, Lcom/unity3d/player/M0;->g:Z

    iget-object v10, p0, Lcom/unity3d/player/M0;->h:Ljava/lang/String;

    iget v11, p0, Lcom/unity3d/player/M0;->i:I

    iget-boolean v12, p0, Lcom/unity3d/player/M0;->j:Z

    iget-boolean v13, p0, Lcom/unity3d/player/M0;->k:Z

    invoke-interface/range {v3 .. v13}, Lcom/unity3d/player/a/r;->a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V

    .line 375
    iget-object v0, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/r;

    move-result-object v0

    new-instance v3, Lcom/unity3d/player/L0;

    invoke-direct {v3, p0}, Lcom/unity3d/player/L0;-><init>(Lcom/unity3d/player/M0;)V

    invoke-interface {v0, v3}, Lcom/unity3d/player/a/r;->a(Lcom/unity3d/player/L0;)V

    .line 383
    iget-object v0, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$fgetmSoftInput(Lcom/unity3d/player/UnityPlayerForActivityOrService;)Lcom/unity3d/player/a/r;

    move-result-object v0

    invoke-interface {v0}, Lcom/unity3d/player/a/r;->a()V

    .line 384
    iget-object v0, p0, Lcom/unity3d/player/M0;->m:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-static {v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->-$$Nest$mnativeReportKeyboardConfigChanged(Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_72} :catch_7a
    .catchall {:try_start_3 .. :try_end_72} :catchall_78

    .line 392
    :goto_72
    iget-object v0, p0, Lcom/unity3d/player/M0;->l:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    return-void

    :catchall_78
    move-exception v0

    goto :goto_8c

    :catch_7a
    move-exception v0

    .line 388
    :try_start_7b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/unity3d/player/a/t;->Log(ILjava/lang/String;)V
    :try_end_8b
    .catchall {:try_start_7b .. :try_end_8b} :catchall_78

    goto :goto_72

    .line 392
    :goto_8c
    iget-object v1, p0, Lcom/unity3d/player/M0;->l:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 393
    throw v0
.end method
