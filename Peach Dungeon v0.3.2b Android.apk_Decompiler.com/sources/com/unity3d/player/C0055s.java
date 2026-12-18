package com.unity3d.player;

import java.lang.reflect.AccessibleObject;

/* JADX INFO: renamed from: com.unity3d.player.s, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0055s {
    public final Class a;
    public final String b;
    public final String c;
    public final int d;
    public volatile AccessibleObject e;

    public C0055s(Class cls, String str, String str2) {
        this.a = cls;
        this.b = str;
        this.c = str2;
        this.d = str2.hashCode() + ((str.hashCode() + ((cls.hashCode() + 527) * 31)) * 31);
    }

    public final int hashCode() {
        return this.d;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof C0055s) {
            C0055s c0055s = (C0055s) obj;
            if (this.d == c0055s.d && this.c.equals(c0055s.c) && this.b.equals(c0055s.b) && this.a.equals(c0055s.a)) {
                return true;
            }
        }
        return false;
    }
}
