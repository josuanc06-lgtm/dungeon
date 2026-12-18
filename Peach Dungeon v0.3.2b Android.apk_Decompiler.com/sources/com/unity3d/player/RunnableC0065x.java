package com.unity3d.player;

/* JADX INFO: renamed from: com.unity3d.player.x, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class RunnableC0065x implements Runnable {
    public final /* synthetic */ DialogC0067y a;

    public RunnableC0065x(DialogC0067y dialogC0067y) {
        this.a = dialogC0067y;
    }

    @Override // java.lang.Runnable
    public final void run() {
        C c = this.a.d;
        c.a(c.b(), true);
    }
}
