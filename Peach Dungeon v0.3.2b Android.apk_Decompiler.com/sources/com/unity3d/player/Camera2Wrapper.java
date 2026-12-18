package com.unity3d.player;

import android.content.Context;
import android.graphics.Rect;
import android.hardware.camera2.CameraManager;
import android.view.Surface;
import com.unity3d.player.a.AbstractC0019t;
import com.unity3d.player.a.C0014n;
import com.unity3d.player.a.InterfaceC0017q;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class Camera2Wrapper implements InterfaceC0017q {
    public final Context a;
    public C0047o b = null;

    private final native void initCamera2Jni();

    private final native void nativeFrameReady(Object obj, Object obj2, Object obj3, int i, int i2, int i3);

    private final native void nativeSurfaceTextureReady(Object obj);

    public Camera2Wrapper(Context context) {
        this.a = context;
        initCamera2Jni();
    }

    public int getCamera2Count() {
        return C0047o.getCameraIds(this.a).length;
    }

    public int getCamera2SensorOrientation(int i) {
        return C0047o.c(this.a, i);
    }

    public boolean isCamera2FrontFacing(int i) {
        return C0047o.e(this.a, i);
    }

    public int getCamera2FocalLengthEquivalent(int i) {
        return C0047o.a(this.a, i);
    }

    public int[] getCamera2Resolutions(int i) {
        return C0047o.b(this.a, i);
    }

    public boolean initializeCamera2(int i, int i2, int i3, int i4, int i5, Surface surface) {
        C0047o c0047o;
        if (this.b != null || UnityPlayer.currentActivity == null) {
            return false;
        }
        CameraManager cameraManager = C0047o.B;
        if (PlatformSupport.QUINCE_TART_SUPPORT) {
            c0047o = new C0014n(this);
        } else {
            c0047o = new C0047o(this);
        }
        C0047o c0047o2 = c0047o;
        this.b = c0047o2;
        return c0047o2.a(this.a, i, i2, i3, i4, i5, surface);
    }

    public boolean isCamera2AutoFocusPointSupported(int i) {
        return C0047o.d(this.a, i);
    }

    public boolean setAutoFocusPoint(float f, float f2) {
        C0047o c0047o = this.b;
        if (c0047o != null && c0047o.h > 0) {
            if (!c0047o.m) {
                c0047o.i = f;
                c0047o.j = f2;
                synchronized (c0047o.t) {
                    if (c0047o.r != null && c0047o.A != 2) {
                        c0047o.d();
                    }
                }
                return true;
            }
            AbstractC0019t.Log(5, "Camera2: Setting manual focus point already started.");
        }
        return false;
    }

    public Rect getFrameSizeCamera2() {
        C0047o c0047o = this.b;
        if (c0047o == null) {
            return new Rect();
        }
        return c0047o.e;
    }

    public void closeCamera2() {
        C0047o c0047o = this.b;
        if (c0047o != null) {
            c0047o.a();
        }
        this.b = null;
    }

    public void startCamera2() {
        C0047o c0047o = this.b;
        if (c0047o != null) {
            c0047o.f();
        }
    }

    public void pauseCamera2() {
        C0047o c0047o = this.b;
        if (c0047o != null) {
            c0047o.c();
        }
    }

    public void stopCamera2() {
        C0047o c0047o = this.b;
        if (c0047o != null) {
            c0047o.g();
        }
    }

    public final void a(ByteBuffer byteBuffer, ByteBuffer byteBuffer2, ByteBuffer byteBuffer3, int i, int i2, int i3) {
        nativeFrameReady(byteBuffer, byteBuffer2, byteBuffer3, i, i2, i3);
    }

    public final void a(Object obj) {
        nativeSurfaceTextureReady(obj);
    }
}
