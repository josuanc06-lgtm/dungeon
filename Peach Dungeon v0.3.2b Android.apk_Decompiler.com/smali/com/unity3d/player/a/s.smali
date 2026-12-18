###### Class com.unity3d.player.a.AbstractC0018s (com.unity3d.player.a.s)
.class public abstract Lcom/unity3d/player/a/s;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Landroid/view/inputmethod/InputMethodSubtype;)Ljava/lang/String;
    .registers 1

    .line 9
    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodSubtype;->getLanguageTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
