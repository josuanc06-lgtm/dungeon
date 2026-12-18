package com.unity3d.player;

import android.app.Activity;
import android.app.Dialog;
import android.window.OnBackInvokedDispatcher;
import com.unity3d.player.a.AbstractC0006f;
import com.unity3d.player.a.C0005e;

/* JADX INFO: renamed from: com.unity3d.player.q, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0051q extends com.unity3d.player.a.x {
    public C0005e d;
    public final OnBackInvokedDispatcher e;
    public final int f;

    public C0051q(OnBackInvokedDispatcher onBackInvokedDispatcher, int i, Runnable runnable) {
        super(runnable);
        this.d = null;
        this.f = i;
        this.e = onBackInvokedDispatcher;
    }

    public static com.unity3d.player.a.x a(Object obj, int i, Runnable runnable) {
        com.unity3d.player.a.x xVar;
        if (PlatformSupport.TIRAMISU_SUPPORT && ((obj instanceof Activity) || (obj instanceof Dialog))) {
            xVar = new C0051q(AbstractC0006f.a(obj), i, runnable);
        } else {
            xVar = new com.unity3d.player.a.x(runnable);
        }
        xVar.registerOnBackPressedCallback();
        return xVar;
    }

    @Override // com.unity3d.player.a.x
    public void registerOnBackPressedCallback() {
        if (this.a != null) {
            return;
        }
        super.registerOnBackPressedCallback();
        if (PlatformSupport.TIRAMISU_SUPPORT) {
            C0005e c0005e = new C0005e(this.a);
            this.d = c0005e;
            AbstractC0006f.a(this.e, this.f, c0005e);
        }
    }

    @Override // com.unity3d.player.a.x
    public void unregisterOnBackPressedCallback() {
        if (this.a != null) {
            if (PlatformSupport.TIRAMISU_SUPPORT) {
                AbstractC0006f.a(this.e, this.d);
                this.d = null;
            }
            super.unregisterOnBackPressedCallback();
        }
    }
}
