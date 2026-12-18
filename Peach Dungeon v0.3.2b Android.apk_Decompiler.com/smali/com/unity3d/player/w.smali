###### Class com.unity3d.player.AbstractC0063w (com.unity3d.player.w)
.class public abstract Lcom/unity3d/player/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Lcom/unity3d/player/a/r;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

.field public final c:Landroid/widget/EditText;

.field public d:Z

.field public e:Z

.field public f:Lcom/unity3d/player/L0;

.field public g:Lcom/unity3d/player/q0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayerForActivityOrService;)V
    .registers 3

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p1, p0, Lcom/unity3d/player/w;->a:Landroid/content/Context;

    .line 107
    iput-object p2, p0, Lcom/unity3d/player/w;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    .line 108
    invoke-virtual {p0, p0}, Lcom/unity3d/player/w;->createEditText(Lcom/unity3d/player/w;)Landroid/widget/EditText;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final a(Lcom/unity3d/player/L0;)V
    .registers 2

    .line 143
    iput-object p1, p0, Lcom/unity3d/player/w;->f:Lcom/unity3d/player/L0;

    return-void
.end method

.method public final a(Lcom/unity3d/player/q0;)V
    .registers 2

    .line 148
    iput-object p1, p0, Lcom/unity3d/player/w;->g:Lcom/unity3d/player/q0;

    return-void
.end method

.method public a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .registers 11

    .line 116
    iput-boolean p10, p0, Lcom/unity3d/player/w;->e:Z

    .line 117
    invoke-virtual/range {p0 .. p8}, Lcom/unity3d/player/w;->setupTextInput(Ljava/lang/String;IZZZZLjava/lang/String;I)V

    move-object p1, p0

    .line 119
    invoke-virtual {p0, p9}, Lcom/unity3d/player/w;->setHideInputField(Z)V

    return-void
.end method

.method public final a(Ljava/lang/String;Z)V
    .registers 5

    .line 214
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/EditText;->setSelection(II)V

    .line 215
    iget-object v0, p0, Lcom/unity3d/player/w;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1, p2}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    return-void
.end method

.method public final afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    .line 196
    iget-object v0, p0, Lcom/unity3d/player/w;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, v1}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputStr(Ljava/lang/String;IZ)V

    .line 197
    iget-object p1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p1

    .line 198
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    sub-int/2addr v0, p1

    .line 240
    iget-object v1, p0, Lcom/unity3d/player/w;->b:Lcom/unity3d/player/UnityPlayerForActivityOrService;

    invoke-virtual {v1, p1, v0}, Lcom/unity3d/player/UnityPlayerForActivityOrService;->reportSoftInputSelection(II)V

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    .line 245
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 248
    :cond_6
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public final c()V
    .registers 4

    .line 232
    iget-object v0, p0, Lcom/unity3d/player/w;->a:Landroid/content/Context;

    const-class v1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 233
    iget-object v1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method public abstract createEditText(Lcom/unity3d/player/w;)Landroid/widget/EditText;
.end method

.method public invokeOnClose()V
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/unity3d/player/w;->g:Lcom/unity3d/player/q0;

    if-eqz v0, :cond_12

    .line 474
    iget-object v0, v0, Lcom/unity3d/player/q0;->a:Lcom/unity3d/player/r0;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/unity3d/player/r0;->a:Z

    .line 453
    iget-boolean v1, v0, Lcom/unity3d/player/r0;->b:Z

    if-eqz v1, :cond_12

    .line 455
    iget-object v0, v0, Lcom/unity3d/player/r0;->c:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    :cond_12
    return-void
.end method

.method public isConsumeOutsideTouchesEnabled()Z
    .registers 2

    .line 186
    iget-boolean v0, p0, Lcom/unity3d/player/w;->e:Z

    return v0
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public final setCharacterLimit(I)V
    .registers 5

    .line 262
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    if-eqz v0, :cond_1a

    const/4 v1, 0x0

    if-lez p1, :cond_15

    .line 265
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {v2, p1}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p1, 0x1

    new-array p1, p1, [Landroid/text/InputFilter;

    aput-object v2, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    return-void

    .line 267
    :cond_15
    new-array p1, v1, [Landroid/text/InputFilter;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    :cond_1a
    return-void
.end method

.method public abstract setHideInputField(Z)V
.end method

.method public final setSelection(II)V
    .registers 4

    .line 273
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    add-int/2addr p2, p1

    if-lt v0, p2, :cond_14

    .line 274
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {v0, p1, p2}, Landroid/widget/EditText;->setSelection(II)V

    :cond_14
    return-void
.end method

.method public final setText(Ljava/lang/String;)V
    .registers 3

    .line 253
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    if-eqz v0, :cond_10

    .line 255
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 256
    iget-object v0, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_10
    return-void
.end method

.method public setupTextInput(Ljava/lang/String;IZZZZLjava/lang/String;I)V
    .registers 10

    .line 159
    iget-object p6, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    new-instance v0, Lcom/unity3d/player/v;

    invoke-direct {v0, p0}, Lcom/unity3d/player/v;-><init>(Lcom/unity3d/player/w;)V

    invoke-virtual {p6, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 167
    iget-object p6, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    const/4 v0, -0x1

    invoke-virtual {p6, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 168
    iget-object p6, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    const/4 v0, 0x6

    invoke-virtual {p6, v0}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 169
    iget-object p6, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 170
    iget-object p1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p1, p7}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 171
    iget-object p1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    const/high16 p6, 0x61000000

    invoke-virtual {p1, p6}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 172
    iget-object p1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    if-eqz p3, :cond_2f

    const p3, 0x8000

    goto :goto_31

    :cond_2f
    const/high16 p3, 0x80000

    :goto_31
    const/4 p6, 0x0

    if-eqz p4, :cond_37

    const/high16 p4, 0x20000

    goto :goto_38

    :cond_37
    move p4, p6

    :goto_38
    or-int/2addr p3, p4

    if-eqz p5, :cond_3e

    const/16 p4, 0x80

    goto :goto_3f

    :cond_3e
    move p4, p6

    :goto_3f
    or-int/2addr p3, p4

    if-ltz p2, :cond_5d

    const/16 p4, 0xb

    if-le p2, p4, :cond_47

    goto :goto_5d

    :cond_47
    const/16 p4, 0xc

    .line 25
    new-array p4, p4, [I

    fill-array-data p4, :array_90

    .line 83
    aget p2, p4, p2

    and-int/lit8 p4, p2, 0x2

    if-eqz p4, :cond_5c

    if-eqz p5, :cond_59

    const/16 p3, 0x10

    goto :goto_5a

    :cond_59
    move p3, p6

    :goto_5a
    or-int/2addr p3, p2

    goto :goto_5d

    :cond_5c
    or-int/2addr p3, p2

    .line 172
    :cond_5d
    :goto_5d
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 173
    iget-object p1, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    const/high16 p2, 0x2000000

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    const/4 p1, 0x1

    if-lez p8, :cond_78

    .line 176
    iget-object p2, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    new-instance p3, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {p3, p8}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    new-array p4, p1, [Landroid/text/InputFilter;

    aput-object p3, p4, p6

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    .line 178
    :cond_78
    iget-object p2, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 179
    iget-object p2, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-interface {p3}, Ljava/lang/CharSequence;->length()I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setSelection(I)V

    .line 181
    iget-object p2, p0, Lcom/unity3d/player/w;->c:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/view/View;->setClickable(Z)V

    return-void

    :array_90
    .array-data 4
        0x1
        0x4001
        0x3002
        0x11
        0x2
        0x3
        0x2061
        0x21
        0x1
        0x4021
        0x11
        0x2002
    .end array-data
.end method
