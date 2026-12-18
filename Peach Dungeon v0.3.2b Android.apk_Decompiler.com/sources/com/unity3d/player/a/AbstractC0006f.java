package com.unity3d.player.a;

import android.app.Activity;
import android.app.Dialog;
import android.window.OnBackInvokedDispatcher;

/* JADX INFO: renamed from: com.unity3d.player.a.f, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractC0006f {
    public static OnBackInvokedDispatcher a(Object obj) {
        if (obj instanceof Activity) {
            return ((Activity) obj).getOnBackInvokedDispatcher();
        }
        if (obj instanceof Dialog) {
            return ((Dialog) obj).getOnBackInvokedDispatcher();
        }
        throw new IllegalArgumentException("Unsupported context type when getting '" + obj.getClass().getName() + "' OnBackInvokedDispatcher");
    }

    public static void a(OnBackInvokedDispatcher onBackInvokedDispatcher, int i, C0005e c0005e) {
        onBackInvokedDispatcher.registerOnBackInvokedCallback(i, c0005e);
    }

    public static void a(OnBackInvokedDispatcher onBackInvokedDispatcher, C0005e c0005e) {
        onBackInvokedDispatcher.unregisterOnBackInvokedCallback(c0005e);
    }
}
