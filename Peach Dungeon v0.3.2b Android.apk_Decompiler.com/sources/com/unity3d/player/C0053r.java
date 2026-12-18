package com.unity3d.player;

import com.unity3d.player.a.AbstractC0019t;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;

/* JADX INFO: renamed from: com.unity3d.player.r, reason: case insensitive filesystem */
/* JADX INFO: loaded from: classes.dex */
public final class C0053r implements InvocationHandler {
    public final RunnableC0059u a;
    public final UnityPlayer b;
    public final long c;
    public final /* synthetic */ long d;

    public C0053r(long j, UnityPlayer unityPlayer) {
        this.d = j;
        long j2 = ReflectionHelper.b;
        this.a = new RunnableC0059u(j2, j);
        this.b = unityPlayer;
        this.c = j2;
    }

    public static Object a(Object obj, Method method, Object[] objArr, C0057t c0057t) {
        try {
            if (objArr == null) {
                try {
                    objArr = new Object[0];
                } catch (NoClassDefFoundError unused) {
                    AbstractC0019t.Log(6, "Java interface default methods are only supported since Android Oreo");
                    ReflectionHelper.nativeProxyLogJNIInvokeException(c0057t.a);
                    c0057t.a = 0L;
                    return null;
                }
            }
            Class<?> declaringClass = method.getDeclaringClass();
            Constructor declaredConstructor = MethodHandles.Lookup.class.getDeclaredConstructor(Class.class, Integer.TYPE);
            declaredConstructor.setAccessible(true);
            Object objInvokeWithArguments = ((MethodHandles.Lookup) declaredConstructor.newInstance(declaringClass, 2)).in(declaringClass).unreflectSpecial(method, declaringClass).bindTo(obj).invokeWithArguments(objArr);
            long j = c0057t.a;
            if (j != 0) {
                ReflectionHelper.nativeProxyJNIFreeGCHandle(j);
            }
            return objInvokeWithArguments;
        } catch (Throwable th) {
            long j2 = c0057t.a;
            if (j2 != 0) {
                ReflectionHelper.nativeProxyJNIFreeGCHandle(j2);
            }
            throw th;
        }
    }

    @Override // java.lang.reflect.InvocationHandler
    public final Object invoke(Object obj, Method method, Object[] objArr) {
        if (!ReflectionHelper.beginProxyCall(this.c)) {
            AbstractC0019t.Log(6, "Scripting proxy object was destroyed, because Unity player was unloaded.");
            return null;
        }
        try {
            Object objNativeProxyInvoke = ReflectionHelper.nativeProxyInvoke(this.d, method.getName(), objArr);
            if (!(objNativeProxyInvoke instanceof C0057t)) {
                return objNativeProxyInvoke;
            }
            C0057t c0057t = (C0057t) objNativeProxyInvoke;
            if (c0057t.b && (method.getModifiers() & 1024) == 0) {
                return a(obj, method, objArr, c0057t);
            }
            ReflectionHelper.nativeProxyLogJNIInvokeException(c0057t.a);
            return null;
        } finally {
            ReflectionHelper.endProxyCall();
        }
    }

    public void finalize() throws Throwable {
        this.b.invokeOnMainThread(this.a);
        super.finalize();
    }
}
