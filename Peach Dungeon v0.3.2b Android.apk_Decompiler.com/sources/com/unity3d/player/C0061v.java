package com.unity3d.player;

import android.view.KeyEvent;
import android.widget.TextView;

/* JADX INFO: renamed from: com.unity3d.player.v, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0061v implements TextView.OnEditorActionListener {
    public final /* synthetic */ AbstractC0063w a;

    public C0061v(AbstractC0063w abstractC0063w) {
        this.a = abstractC0063w;
    }

    @Override // android.widget.TextView.OnEditorActionListener
    public final boolean onEditorAction(TextView textView, int i, KeyEvent keyEvent) {
        if (i == 6) {
            AbstractC0063w abstractC0063w = this.a;
            abstractC0063w.a(abstractC0063w.b(), false);
        }
        return false;
    }
}
