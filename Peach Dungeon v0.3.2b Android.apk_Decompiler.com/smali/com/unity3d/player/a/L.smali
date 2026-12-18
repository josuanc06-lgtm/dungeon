###### Class com.unity3d.player.a.L (com.unity3d.player.a.L)
.class public final Lcom/unity3d/player/a/L;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public d:Landroid/graphics/Bitmap;

.field public e:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x1000000

    .line 26
    iput p1, p0, Lcom/unity3d/player/a/L;->c:I

    .line 33
    iput p2, p0, Lcom/unity3d/player/a/L;->a:I

    .line 34
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "unity_static_splash"

    const-string v1, "drawable"

    invoke-virtual {p1, v0, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/unity3d/player/a/L;->b:I

    if-eqz p1, :cond_24

    .line 37
    invoke-virtual {p0}, Landroid/view/View;->forceLayout()V

    .line 40
    :cond_24
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "staticSplashScreenBackgroundColor"

    const-string v1, "color"

    invoke-virtual {p1, v0, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_4c

    .line 43
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    iput p1, p0, Lcom/unity3d/player/a/L;->c:I

    .line 45
    :cond_4c
    iget p1, p0, Lcom/unity3d/player/a/L;->c:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method public final onDetachedFromWindow()V
    .registers 3

    .line 134
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 136
    iget-object v0, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    .line 138
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 139
    iput-object v1, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    .line 141
    :cond_d
    iget-object v0, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_16

    .line 143
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 144
    iput-object v1, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    :cond_16
    return-void
.end method

.method public final onLayout(ZIIII)V
    .registers 13

    .line 51
    iget p1, p0, Lcom/unity3d/player/a/L;->b:I

    if-nez p1, :cond_6

    goto/16 :goto_c7

    .line 54
    :cond_6
    iget-object p1, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    const/4 p2, 0x0

    if-nez p1, :cond_1e

    .line 56
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 58
    iput-boolean p2, p1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 59
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    iget p4, p0, Lcom/unity3d/player/a/L;->b:I

    invoke-static {p3, p4, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    .line 62
    :cond_1e
    iget-object p1, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 63
    iget-object p3, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    .line 65
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p4

    .line 66
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p5

    if-eqz p4, :cond_c7

    if-nez p5, :cond_38

    goto/16 :goto_c7

    :cond_38
    int-to-float v0, p1

    int-to-float v1, p3

    div-float/2addr v0, v1

    int-to-float v1, p4

    int-to-float v2, p5

    div-float v3, v1, v2

    cmpg-float v3, v3, v0

    const/4 v4, 0x1

    if-gtz v3, :cond_46

    move v3, v4

    goto :goto_47

    :cond_46
    move v3, p2

    .line 74
    :goto_47
    iget v5, p0, Lcom/unity3d/player/a/L;->a:I

    invoke-static {v5}, Lcom/unity3d/player/a/k;->a(I)I

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_64

    if-eq v5, v4, :cond_55

    if-eq v5, v6, :cond_55

    goto :goto_6e

    .line 95
    :cond_55
    iget p1, p0, Lcom/unity3d/player/a/L;->a:I

    const/4 p3, 0x3

    if-ne p1, p3, :cond_5c

    move p1, v4

    goto :goto_5d

    :cond_5c
    move p1, p2

    :goto_5d
    xor-int/2addr p1, v3

    if-eqz p1, :cond_6b

    div-float/2addr v1, v0

    float-to-int p3, v1

    move p1, p4

    goto :goto_6e

    :cond_64
    if-ge p4, p1, :cond_69

    div-float/2addr v1, v0

    float-to-int p3, v1

    move p1, p4

    :cond_69
    if-ge p5, p3, :cond_6e

    :cond_6b
    mul-float/2addr v2, v0

    float-to-int p1, v2

    move p3, p5

    .line 103
    :cond_6e
    :goto_6e
    iget-object p4, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    if-eqz p4, :cond_8d

    .line 105
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    if-ne p4, p1, :cond_81

    iget-object p4, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p4

    if-ne p4, p3, :cond_81

    goto :goto_c7

    .line 110
    :cond_81
    iget-object p4, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    iget-object p5, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    if-eq p4, p5, :cond_8d

    .line 112
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p4, 0x0

    .line 113
    iput-object p4, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    .line 118
    :cond_8d
    iget-object p4, p0, Lcom/unity3d/player/a/L;->d:Landroid/graphics/Bitmap;

    invoke-static {p4, p1, p3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    .line 120
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {p1, p3}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 124
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    iget p3, p0, Lcom/unity3d/player/a/L;->c:I

    invoke-direct {p1, p3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 125
    new-instance p3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    iget-object p5, p0, Lcom/unity3d/player/a/L;->e:Landroid/graphics/Bitmap;

    invoke-direct {p3, p4, p5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/16 p4, 0x11

    .line 126
    invoke-virtual {p3, p4}, Landroid/graphics/drawable/BitmapDrawable;->setGravity(I)V

    .line 128
    new-instance p4, Landroid/graphics/drawable/LayerDrawable;

    new-array p5, v6, [Landroid/graphics/drawable/Drawable;

    aput-object p1, p5, p2

    aput-object p3, p5, v4

    invoke-direct {p4, p5}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_c7
    :goto_c7
    return-void
.end method
